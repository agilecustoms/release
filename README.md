# release

Release software artifacts in AWS (S3, ECR, CodeArtifact), Google Artifact Registry and NPM with consistent versioning!

![Cover](docs/images/cover.png)

You can release **any combination** of software packages, binary files, docker images, and raw repo files

This is especially useful in microservices where the release is a _binary_ + _IaC_ versioned via git tag

## Features

- automatic and manual [version generation][version-generation]
- release notes generation and changelog update
- [floating tags][floating-tags] —
  given the current version is `1.2.3` and you release `1.2.4` then also create/move tags `1.2`, `1` and `latest`
- [maintenance releases][maintenance-releases] — made from branch like `1.x.x`
  (given `2.x.x` development is in `main`)
- [prereleases][prereleases] — develop a next (often major, sometimes minor) version,
  typically made from a branch `next`
- [dev-release](./docs/features/dev-release.md) —
  ability to publish artifacts for dev testing when testing on a local machine is impossible/complicated
- [idempotency](./docs/features/idempotency.md) — ability to re-run the action without side effects
- GitHub release

## Artifact types ⇔ features

| Artifact type                                    | floating tags | idempotency | dev-release | auto cleanup |
|--------------------------------------------------|---------------|-------------|-------------|--------------|
| [git][git]                                       | ✅            | ✅          | ✅ ️         | ✅           |
| [AWS S3][aws-s3]                                 | ✅            | ✅          | ✅          | ✅           |
| [AWS ECR][aws-ecr]                               | ✅            | ✅          | ✅          | ✅           |
| [AWS CodeArtifact maven][aws-codeartifact-maven] | ❌️            | ⚠️          | ❌️          | N/A          |
| [GCP Artifact Registry][gcp-artifact-registry]   | ✅            | ✅          | ⚠️          | ✅           |
| [npmjs][npmjs]                                   | ✅            | ⚠️          | ❌️          | N/A          |

_See the respective artifact type to learn about idempotency limitations ⚠️_

## Usage

All examples are structured by [artifact types][artifact-types] and [features](./README.md#features)

The example below shows how to publish binaries in S3:

```yaml
name: Release

on:
  push: # note that 'pull_request' and 'pull_request_target' are not supported
    branches:
      - main

jobs:
  Release:
    runs-on: ubuntu-latest
    environment: release # has secret RELEASE_APP_PRIVATE_KEY - GitHub App that bypasses branch protection rule
    permissions:
      contents: read     # to checkout the code
      id-token: write    # to assume AWS role via OIDC
    steps:
      # (example) package AWS Lambda code as a zip archive in ./s3 directory
        
      - name: Release
        uses: agilecustoms/release@v6
        with:
          aws-account: ${{ vars.AWS_ACCOUNT_DIST }}
          aws-region: us-east-1
          aws-role: 'ci/publisher'
          aws-s3-bucket: 'mycompany-dist'
          app-client-id: ${{ vars.RELEASE_APP_CLIENT_ID }}
          app-private-key: ${{ secrets.RELEASE_APP_PRIVATE_KEY }}
```

Assume:
- you store artifacts in AWS account "Dist" and its number is stored in GH org variable `AWS_ACCOUNT_DIST`
- you have an S3 bucket `mycompany-dist` in `us-east-1` region
- there is a role `ci/publisher` with permissions to upload files in this S3 bucket and trust policy that allows to
  assume this role from GH action
- you have repo `mycompany/myapp`
- current release branch `main` has a protection rule so all changes must be done via PR
- you have a GH environment `release` associated with branch `main`
- there is a GitHub App allowed to bypass the branch protection rule ([setup](./docs/github-app.md)):
  its client ID is in GH org variable `RELEASE_APP_CLIENT_ID`, its private key in environment secret
  `RELEASE_APP_PRIVATE_KEY` (a PAT works too, see [authorization][authorization])
- the latest tag is `v1.2.3`

Scenario:
- a developer made a feature branch and a commit with message `feat: new-feature`
(alternatively use input [version-bump][version-generation-version-bump] for default minor/patch
bump)
- the developer created and merged a PR which triggered a `Release` workflow
- build steps (omitted) produced a directory `./s3` with files (like a zip archive for AWS Lambda)

The action will:
- generate a new version `1.3.0` (minor bump based on commit message prefix `feat:`)
- upload files from `./s3` directory to S3 bucket `mycompany-dist` at path `/myapp/1.3.0/`
- update `CHANGELOG.md` with release notes
- push tags `v1.3.0`, `v1.3`, `v1` and `latest` to the remote repository
- create a GH Release tied to tag `v1.3.0`

### Inputs

_There are no required inputs. The action only controls that the combination of inputs is valid_

| Name                           | Default           | Description                                                    |
|--------------------------------|-------------------|----------------------------------------------------------------|
| app-client-id                  |                   | GitHub App to push (instead of PAT), [details][authorization]  |
| app-private-key                |                   | Private key of the GitHub App, used with `app-client-id`       |
| aws-account                    |                   | AWS account to publish artifacts to                            |
| aws-codeartifact-domain        |                   | AWS CodeArtifact domain name, e.g., `mycompany`                |
| aws-codeartifact-maven         |                   | `build` or `publish`, see details                              |
| aws-codeartifact-repository    | maven             | CodeArtifact repository, used with `aws-codeartifact-maven`    |
| aws-ecr                        |                   | If true, push docker image to AWS ECR, [example][aws-ecr]      |
| aws-region                     |                   | AWS region                                                     |
| aws-role                       |                   | AWS IAM role to assume to publish, e.g., `ci/publisher`        |
| aws-s3-bucket                  |                   | AWS S3 bucket to upload artifacts to                           |
| aws-s3-dir                     |                   | S3 bucket directory to upload artifacts to, see details        |
| changelog-file                 | CHANGELOG.md      | Deprecated: changelog path, `''` disables it, see details      |
| changelog-title                | # Changelog       | Deprecated: title of the changelog (first line), see details   |
| config                         |                   | Release configuration as YAML, see details                     |
| dev-branch-prefix              | feature/          | Required branch prefix for dev-releases, see details           |
| dev-release                    | false             | Temporary named release for dev testing, see details           |
| dry-run                        | false             | Print the next version and notes, publish nothing, see details |
| floating-tags                  | true              | Deprecated: release `1.2.4` also as `1.2`, `1`, `latest`       |
| gcp-artifact-repository        |                   | Artifact Registry repo to push docker image to, e.g. `my-repo` |
| gcp-project                    |                   | Google Cloud project to publish artifacts to                   |
| gcp-region                     |                   | Region of Artifact Registry repository, e.g. `us-east1`        |
| gcp-service-account            |                   | Service account short name to impersonate, e.g. `ci-publisher` |
| gcp-workload-identity-provider |                   | Workload Identity Provider full name, see details              |
| github-token                   |                   | PAT to push, replaces deprecated env variable `GH_TOKEN`       |
| java-cache                     | maven             | Maven dependency cache, empty string `""` disables it          |
| java-cache-dependency-path     | **/pom.xml        | Files hashed into the Maven cache key                          |
| java-cache-key                 | default           | Name of the Maven cache to restore, see details                |
| java-distribution              | temurin           | Java distribution, Temurin is pre-cached in ubuntu-latest      |
| java-version                   | 21                | Java version to use, [example][aws-codeartifact-maven]         |
| npm-publish                    | false             | If true, publish package to npmjs.com, [example][npmjs]        |
| npm-visibility                 | public            | With `npm-publish`: `public` or `private` (not tested yet)     |
| pre-publish-script             |                   | Script to update version in custom files, see details          |
| python-version                 | 3.13              | Python version. Not in use right now                           |
| release-branches               |                   | Deprecated: semantic-release branches, use `config`            |
| release-channel                |                   | Channel when `version` is set explicitly, see details          |
| release-gh                     | true              | If true, create a GitHub release                               |
| release-plugins                |                   | Deprecated: semantic-release plugins, use `config`             |
| summary                        | (see description) | Text to print in step summary, see details                     |
| tag-format                     | v${version}       | Deprecated: git tag format, see details                        |
| update-version-in-manifest     | true              | Update version in pom.xml, package.json, pyproject.toml        |
| version                        |                   | Explicit version instead of auto-generation, see details       |
| version-bump                   |                   | Bump version w/o conventional commits, see details             |

Details:
- deprecated inputs are removed in v7, see [configuration](./docs/configuration.md#migration-from-releasercjson):
  - `release-branches` and `release-plugins` (semantic-release format) are replaced by `config`.
    In 6.x they are still read and the equivalent YAML is printed in the log with a warning
  - `tag-format`, `floating-tags`, `changelog-file`, `changelog-title` are keys of `.release.yml` and `config`.
    In 6.x the inputs still win over the file, since they always have a value: set these four by input
- `aws-account`: AWS account to publish artifacts to. Not needed if there are no artifacts, just a git tag
- `aws-codeartifact-maven`: Two possible values: build and publish.
  publish - publish maven artifacts to AWS CodeArtifact, build - just access CodeArtifact to update version in pom.xml
- `aws-s3-dir`: Allows you to specify AWS S3 bucket directory to upload artifacts to.
  By default, just place in `bucket/{repo-name}/{version}/*`
- `dev-branch-prefix`: Allows you to enforce branch prefix for dev-releases; this helps to write auto-disposal rules.
  Empty string disables enforcement
- `dev-release`: Allows you to create a temporary named release, mainly for dev testing.
  Implementation is different for all supported artifact types
- `floating-tags`: When next version to be released is `1.2.4`, then also release `1.2`, `1` and `latest`.
  Not desired for public terraform modules
- `gcp-workload-identity-provider`: Workload Identity Provider full name:
  `projects/{number}/locations/global/workloadIdentityPools/{pool}/providers/{id}`
- `java-cache-key`: Name of the Maven cache to restore (read-only, saved by the build job),
  see [gha-setup-java](https://github.com/agilecustoms/gha-setup-java) `java-cache-key`
- `pre-publish-script`: Custom shell script that allows you to update version in arbitrary file(s),
  not only files governed by build tool (pom.xml, package.json, etc.).
  In this script you can use variables `$version` (e.g. `1.2.3`) and `$git_tag` (e.g. `v1.2.3`).
  Script changes in tracked files go into the release commit; to include a new file, `git add` it in the script.
  See example in [npmjs][npmjs]
- `config`: release branches, commit types, tag format, changelog as YAML, same schema as file `.release.yml`
  in the repository. Meant for a company wrapper action, see [configuration](./docs/configuration.md)
- `dry-run`: the next version and the release notes are printed, and nothing is published, committed or tagged.
  Use it in a PR workflow to check a change of `.release.yml`, see [configuration](./docs/configuration.md)
- `release-channel`: Repeat `.release.yml` `channel` behavior when `version` is set explicitly.
  See [floating-tags][floating-tags] for details
- `summary`: Text to print in step summary. Can use `${version}` placeholder. Default is `### Released ${version}`.
  Set to an empty string to omit summary generation
- `tag-format`: Git tag format, default git tag is `v1.0.0` _(default is in code level, not input value)_.
  Applies only to git tags: version in manifests, S3 path and Docker tag is always bare `1.0.0`.
  Use `${version}` to remove `v` prefix from git tags
- `version`: [Explicit version][version-generation-explicit-version]
  to use instead of auto-generation
- `version-bump`: Allows you to [bump a version][version-generation-version-bump]
  without conventional commits

### Outputs

| Name    | Description                                                                                           |
|---------|-------------------------------------------------------------------------------------------------------|
| git-tag | Git tag of the release: version with `tag-format` applied, e.g. `v1.2.3`                              |
| version | Generated (or `version` input) version, bare, e.g. `1.2.3`, same as in manifests, S3 path, Docker tag |

### Environment variables

| Name     | Description                                                                                                                                    |
|----------|------------------------------------------------------------------------------------------------------------------------------------------------|
| GH_TOKEN | Deprecated: env variable of the step is visible to all steps of the action. Use inputs `app-*` or `github-token`, see [details][authorization] |

One of `app-client-id` + `app-private-key`, `github-token` or (deprecated) `GH_TOKEN` is required
to push to a protected branch and create a GitHub release

## Ecosystem

The action comes with an **ecosystem**:
- Terraform module to create a Release-ready [GitHub
  repository](https://registry.terraform.io/modules/agilecustoms/repo/github/latest)
- Terraform modules to provide AWS policies to
  [read](https://registry.terraform.io/modules/agilecustoms/ci-builder/aws/latest) and
  [publish](https://registry.terraform.io/modules/agilecustoms/ci-publisher/aws/latest) artifacts
- GitHub Actions to use in build workflows, e.g.,
  [setup-maven-codeartifact](https://github.com/agilecustoms/setup-maven-codeartifact)
- documentation and examples for all supported [artifact types][artifact-types]
- [Authorization and Security][authorization] — how to make releases secure, including self-service
  (dev-releases)
- [GitHub App setup](./docs/github-app.md) — release with a GitHub App instead of a PAT, step by step
- Release workflow [best practices](./docs/best-practices.md)
- Articles: 🧩 [Software distribution in
  AWS](https://www.linkedin.com/pulse/software-distribution-aws-alexey-chekulaev-ubl0e),
  🧩 [GitFlow vs Build-and-deploy](https://www.linkedin.com/pulse/gitflow-build-and-deploy-alex-chekulaev-lvive)

## License

This project is released under the [MIT License](./LICENSE)

## Misc

- [More about this project](./docs/about.md): history, motivation
- [Troubleshooting](./docs/troubleshooting.md)
- [Contribution guideline](./docs/contribution.md)
- [Feature test coverage](./docs/test-coverage.md)

## Acknowledgements

- https://github.com/semantic-release/semantic-release — NPM library to generate the next version and release notes.
  Essential part of `agilecustoms/release` v1-v5, since v6 [release-gen](https://github.com/agilecustoms/release-gen)
  computes the version and notes the same way with its own code
- https://github.com/cycjimmy/semantic-release-action — GH action wrapper for `semantic-release` library.
  Used as a reference on how to write my own GH action-adapter for semantic-release
- https://github.com/anothrNick/github-tag-action —
  easy and powerful GH action to generate the next version and push it as a tag.
  Used it for almost 2 years until switched to semantic-release
- https://github.com/googleapis/release-please-action — GH action to create release PRs based on conventional commits

[artifact-types]: ./docs/artifact-types/index.md
[authorization]: ./docs/authorization.md
[aws-codeartifact-maven]: ./docs/artifact-types/aws-codeartifact-maven.md
[aws-ecr]: ./docs/artifact-types/aws-ecr.md
[aws-s3]: ./docs/artifact-types/aws-s3.md
[floating-tags]: ./docs/features/floating-tags.md
[gcp-artifact-registry]: ./docs/artifact-types/gcp-artifact-registry.md
[git]: ./docs/artifact-types/git.md
[maintenance-releases]: ./docs/features/maintenance-release.md
[npmjs]: ./docs/artifact-types/npmjs.md
[prereleases]: ./docs/features/prerelease.md
[version-generation]: ./docs/features/version-generation.md
[version-generation-explicit-version]: ./docs/features/version-generation.md#explicit-version
[version-generation-version-bump]: ./docs/features/version-generation.md#version-bump
