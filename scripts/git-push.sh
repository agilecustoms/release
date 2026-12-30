#!/usr/bin/env bash
# Commit release changes, (re)create tags and push them atomically along with the branch
# Inputs (env): CHANGELOG_FILE, GIT_TAG, GIT_TAGS, VERSION, PRERELEASE, CHANNEL, SERVICE, GH_TOKEN (optional),
#   NPM_PUBLISH, CODEARTIFACT_MAVEN, CODEARTIFACT_NPM (registries published before this step that never take a version twice)
set -eo pipefail

branch="$GITHUB_REF_NAME"

# fix any permission issues from earlier steps (npm version can create files with root permissions)
sudo chown -R "$(id -un):$(id -gn)" .

# stage files that might be modified/deleted by previous steps (ignore new files)
git add -u
# one legitime new file is CHANGELOG.md, which is created by release-gen step
[ -f "$CHANGELOG_FILE" ] && git add "$CHANGELOG_FILE"
# identity for the release commit and the git note of a prerelease channel (a prerelease may have nothing to commit)
git config --global user.name "github-actions[bot]"
git config --global user.email "41898282+github-actions[bot]@users.noreply.github.com"
if ! git diff --cached --quiet; then
  git status --porcelain
  git commit -m "Release version $GIT_TAG [skip ci]"
else
  echo "No changes to commit."
fi

for tag in $GIT_TAGS; do
  git tag -d "$tag" >/dev/null 2>&1 || true
  git tag "$tag"
done

# turn "v1.2.3 v1.2 v1 channel" into "+refs/tags/v1.2.3 +refs/tags/v1.2 +refs/tags/v1 +refs/tags/channel"
# leading '+' forces update of individual ref - needed for floating tags (v1.2, v1, channel) that move on each release
refs=$(echo "$GIT_TAGS" | sed 's/[^ ][^ ]*/+refs\/tags\/&/g')

# the notes ref keeps the semantic-release name: prerelease channels of existing repos are stored there
if [ -z "$VERSION" ] && [ "$PRERELEASE" = "true" ]; then
  git notes --ref semantic-release add -f -m "{\"channels\":[\"$CHANNEL\"]}"
  refs="$refs +refs/notes/semantic-release"
fi

# To run 'git push' you need write permission
# Option 1. job permissions: contents: write (not good for protected branches though)
#  (checkout@v <  6) .git/config is pre-configured with a ${{ github.token }}
#  (checkout@v >= 6) credentials in a separate file under $RUNNER_TEMP
# Option 2. use an explicit token (GitHub App token or PAT) passed as env variable 'GH_TOKEN'
#  => need to apply it to make 'git push' work, but first need to undo checkout@v5/6 configs as they might "win"
# Note: release-gen action also calls some git commands,
#  So this Git authorization patch must be either AFTER release-gen step, or retest release-gen if place BEFORE it
if [ -n "${GH_TOKEN:-}" ]; then
  # checkout@v6: remove includeIf sections (credentials stored in $RUNNER_TEMP file)
  git config --local --remove-section "includeIf.gitdir:/home/runner/work/$SERVICE/$SERVICE/.git" 2>/dev/null || true
  git config --local --remove-section "includeIf.gitdir:/home/runner/work/$SERVICE/$SERVICE/.git/worktrees/*" 2>/dev/null || true
  git config --local --remove-section includeIf.gitdir:/github/workspace/.git 2>/dev/null || true
  git config --local --remove-section "includeIf.gitdir:/github/workspace/.git/worktrees/*" 2>/dev/null || true
  # checkout@v5: remove the injected auth header from .git/config
  git config --local --unset-all http.https://github.com/.extraheader 2>/dev/null || true
  # set the remote URL to use PAT token for authentication
  git remote set-url origin "https://x-access-token:${GH_TOKEN}@github.com/${GITHUB_REPOSITORY}.git"
fi

# push changes along with tags atomically
# branch is NOT force-pushed: if someone pushed to the branch while release was running, push fails (and no tags pushed)
# instead of silently overwriting their commits. Tags and notes are forced individually via '+' prefix (see above)
# shellcheck disable=SC2086 # $refs is a space-separated list of refspecs
if ! git push --atomic origin "$branch" $refs; then
  # git's own hint ("use 'git pull' before pushing again") is misleading in CI, so explain the common case
  fetched=false
  git fetch -q origin "$branch" 2>/dev/null && fetched=true
  if $fetched && [ "$(git log -1 --format=%s FETCH_HEAD)" = "Release version $GIT_TAG [skip ci]" ]; then
    # re-run of a successful run (explicit version: release generation doesn't stop it), its release commit is there
    echo "::error title=Release aborted: $GIT_TAG already released::'$branch' already has the release commit of $GIT_TAG (an earlier attempt of this run?), nothing was pushed"
  elif $fetched && [ -n "$(git rev-list HEAD..FETCH_HEAD)" ]; then
    # the newer run computes the same version: npm and CodeArtifact refuse it, so it can't release this one
    published=$( { [ "${NPM_PUBLISH:-}" = true ] && echo npm; { [ "${CODEARTIFACT_MAVEN:-}" = publish ] || [ "${CODEARTIFACT_NPM:-}" = true ]; } && echo CodeArtifact; true; } | paste -sd, - )
    next="The workflow run for the newer commit should release everything together. If there is no such run (e.g. [skip ci]) or it fails - re-run that one or push again, re-running this run would fail the same way"
    [ -n "$published" ] && next="This run already published $GIT_TAG to $published, which never take a version twice: the run for the newer commit fails there. Release the next version: explicit input version (ex: the next patch) or a commit that bumps higher (feat: for a minor)"
    echo "::error title=Release aborted: '$branch' changed during release::Commits were pushed to '$branch' while this release was running, so nothing was pushed (no release commit, no tags). $next"
    echo "Commits pushed to '$branch' during release:"
    git log --format='  %h %s (%an, %cd)' --date=format:'%H:%M:%S' HEAD..FETCH_HEAD
  else
    echo "::error title=Release aborted: git push failed::Atomic push of '$branch' and tags ($refs) was rejected, nothing was pushed. See git output above"
  fi
  exit 1
fi
