# Migration Guide

## v6 -> v7

Release behavior that is a property of the repository is configured in file `.release.yml` (or input `config`
of a wrapper action), see [configuration](./configuration.md). The inputs and the semantic-release file
that described it before are gone: `.releaserc.json` fails the release with a hint, an input still passed
is ignored with a GitHub warning "Unexpected input(s)", so check the workflow log after the switch

| removed                            | `.release.yml` / `config`                                                 |
|------------------------------------|---------------------------------------------------------------------------|
| `.releaserc.json`                  | the whole file, see [migration from .releaserc.json][migration-releaserc] |
| input `release-branches`           | `branches`                                                                |
| input `release-plugins`            | `types`, `rules`                                                          |
| input `release-channel`            | `channel` of the branch in `branches`                                     |
| input `tag-format`                 | `tag-format`                                                              |
| input `floating-tags`              | `floating-tags`                                                           |
| input `changelog-file`             | `changelog.file`; `changelog-file: ''` becomes `changelog: false`         |
| input `changelog-title`            | `changelog.title`                                                         |
| input `dev-branch-prefix`          | `dev-branch-prefix`                                                       |
| input `release-gh`                 | `release-gh`                                                              |
| input `update-version-in-manifest` | `update-version-in-manifest`                                              |
| env variable `GH_TOKEN`            | input `github-token` or a GitHub App, see [authorization][auth]           |

Steps:
1. release once with `agilecustoms/release@v6`: the log and the step summary show the equivalent `.release.yml`
   of `.releaserc.json` and the inputs `release-branches`, `release-plugins` (if the repository has them)
2. put it in `.release.yml` of the repository (or in `config` of your wrapper action), delete `.releaserc.json`
3. move `tag-format`, `floating-tags`, `changelog-file`, `changelog-title` from the inputs to the keys
   (the built-in defaults are `v${version}`, `true`, `CHANGELOG.md`, `# Changelog`: an input with the default value
   is simply dropped). `release-channel` becomes `channel` of the branch: an explicit `version` is released
   from a branch listed in `branches`, with the channel and floating versions of that branch
4. `dev-branch-prefix`, `release-gh: false` and `update-version-in-manifest: false` move from the inputs to the keys too
5. a wrapper action that passed any of the ten inputs through drops them; its `config` input carries the defaults
6. an env variable `GH_TOKEN` of the release step becomes input `github-token`
7. the default `java-version` is 25 (was 21): set `java-version: 21` to stay on Java 21
8. input `python-version` is removed (it was never used): drop it
9. input `npm-visibility` is removed: npm takes the access from `package.json`. A scoped package that was published
   with the default `public` needs `"publishConfig": { "access": "public" }` in `package.json`
10. the action doesn't set up Node 24 anymore: npm steps and `pre-publish-script` use the Node of the job.
    `npm-publish` with trusted publishing needs npm 11.5.1+ and Node 22.14+: current `ubuntu-latest` and `ubuntu-slim`
    have them. On a self-hosted runner or after `actions/setup-node` with an older version,
    add `actions/setup-node` with `node-version: 24` before the action
11. switch to `agilecustoms/release@v7`

## v5 -> v6

Version is now a bare semantic version (`1.2.3`), `tag-format` applies only to git tags
(default `v${version}` -> `v1.2.3`).
Before, version was the same as git tag (`v1.2.3`) and it was used everywhere: S3 path, Docker tags, outputs.

- output `version` is bare: was `v1.2.3`, now `1.2.3`. Use new output `git-tag` if you need the git tag
- output `version-number` (added in v5.5.0) is removed, use `version` instead
- `pre-publish-script`: `$version` is bare `1.2.3`, `$version_number` is removed,
  use `$git_tag` for the git tag `v1.2.3`
- S3 dirs and Docker tags are bare: was `s3://bucket/myapp/v1.2.3/`, now `s3://bucket/myapp/1.2.3/`.
  Update consumers which build S3 key or Docker image tag from a version (e.g. terraform `s3_key` or `image_uri`).
  Artifacts published before keep their `v`-prefixed paths/tags, so pin old versions as `v1.2.3` and new ones as `1.2.3`
- floating tags in S3 and ECR are bare as well: was `v1`, `v1.2`, now `1`, `1.2`.
  Git floating tags keep `tag-format` (`v1`, `v1.2`)
- explicit `version` input: `tag-format` is now applied to the git tag
  (version `1.2.3` -> git tag `v1.2.3`, before it was `1.2.3`).
  A leading `v` in explicit version is ignored (`v1.2.3` -> version `1.2.3`).
  If you rely on git tags without prefix, set `tag-format: ${version}`
- git tags, release commit message (`Release version v1.2.3 [skip ci]`) and GH release name are unchanged
  (they use git tag)

## v4 -> v5

This release is to catch up with [npm changes in Dec 2025][npm-changes-in-dec-2025].
The env variable `NPM_TOKEN` is now gone. Instead, you would need to use boolean input `npm-publish`.
And for actual authorization follow [Trusted publishing for npm packages](https://docs.npmjs.com/trusted-publishers)

## v3 -> v4

In version v1..3 the default preset for version generation was "angular".
And there was an ability to use other presets such as "conventionalcommits" and some less popular ones.
As time goes by, "conventionalcommits" became a de-facto standard in the industry, plus
"conventionalcommits" preset is so flexible that it allows you to mimic any other preset including "angular"!

On top of that, the use non-default present required not intuitive input `npm-extra-deps`.
So instead of making "conventionalcommits" a default,
the author decided to drop support of presets and keep only one "conventionalcommits"

- remove `npm-extra-deps` input from your workflow file
- if you use v1..3 with "conventionalcommits" preset, there will be no difference at all
- if you use v1..3 with default preset (angular), the only difference will be how "conventionalcommits" interprets take
  breaking changes: they use `feat!:` prefix
- if you use v1..3 with other presets, you need to migrate to "conventionalcommits" preset by configuring it via
  `release-plugins` input or `.releaserc.json` file

[npm-changes-in-dec-2025]: https://github.blog/changelog/2025-12-09-npm-classic-tokens-revoked-session-based-auth-and-cli-token-management-now-available/
[migration-releaserc]: ./migration-releaserc.md
[auth]: ./authorization.md
