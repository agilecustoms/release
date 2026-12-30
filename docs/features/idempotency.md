# Idempotency

Failures happen. What to do if a release action fails?

`agilecustoms/release` consists of several steps with three **modify** operations at the end:

1. Validate
2. Release generation
    1. generate a new version
    2. generate release notes (write in /tmp file)
    3. update CHANGELOG.md
3. Login in AWS / Google Cloud
4. Prepare
    1. update version in `package.json` (npm), `pom.xml` (maven), `pyproject.toml` (Python)
    2. run a custom script to update arbitrary files
5. **Publish artifacts**, in this order:
    1. npm
    2. AWS CodeArtifact (npm, Maven)
    3. AWS S3
    4. AWS ECR
    5. Google Artifact Registry
6. **Git push**
    1. commit changes from step 4
    2. add version tag, move floating tags
    3. atomically push commit and refs (tags and notes) to the remote repository
7. **GitHub release**
8. Print summary

Failure on early steps (1-4) is not critical, just fix the issue and re-run the workflow

Then there are three **modify** operations and their consequences/remediation in case of failure:

**Publish artifacts** goes first as it is the most complex (highest chances to fail).
It is _idempotent_, so if a later step fails, it is safe to re-run "Publish artifacts".
npm and CodeArtifact go first: they never take a version twice, so their failures (often permissions)
come before S3, ECR and Artifact Registry, which a re-run overwrites.<br>
_Note: some publish commands are not idempotent (npm publish),
so as workaround they just swallow 'same version already exists' type of errors
if it is not the first workflow run (use `${{ github.run_attempt }}`)_

When a release fails after publishing, there are two ways to recover:
- "Re-run failed jobs" of that run: the same commit, the same version, publishing is repeated
- a new commit (a fix, or the branch moved during the release): the new run computes the same version
  (its git tag wasn't pushed), npm and CodeArtifact refuse it, the error says so.
  Release the next version instead: explicit `version` input (ex: the next patch) or a commit that bumps higher
  (`feat:` for a minor). S3, ECR and Artifact Registry keep the version w/o git tag, delete it if it matters

**Git push** goes next as it is much simpler and less likely to fail.
It is _atomic_, but not _idempotent_. If it fails, it is safe to rerun (bcz previous step is _idempotent_)

**GitHub release** goes last because it needs a git tag to already exist.
It is also very simple — just one command (actual release notes are generated at step 2).
If it fails, re-running the workflow doesn't help: release generation finds that the version tag already exists
and stops before publishing anything (explicit `version` is not checked, it is stopped by git push).
Best remedy – get release notes from `CHANGELOG.md` and create missing release manually via GitHub UI
