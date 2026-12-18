# Configuration

Release behavior that is a property of the repository (release branches, commit types, git tag format, changelog)
is described by one YAML schema. The same YAML is accepted from two places:

- file `.release.yml` in the repository root: the configuration of this repository
- input `config` of `agilecustoms/release`: the same YAML as a string. Meant for a company wrapper action
  that sets defaults for many repositories, see [best practices][best-practices-wrapper]

Decisions that change from run to run stay inputs only: `version`, `version-bump`, `dev-release`, `release-channel`.
Everything else that `agilecustoms/release` takes as an input (AWS account, artifact types, Java version...)
is not part of the schema: it describes how to publish, not how to version

The built-in defaults cover a repository that uses [conventional commits][conventional-commits] with the
[built-in types](#built-in-types), releases from `main`, `next` (beta prerelease) and `N.x.x` maintenance branches:
such a repository needs no configuration

## Example

```yaml
# yaml-language-server: $schema=https://raw.githubusercontent.com/agilecustoms/release-gen/main/release.schema.json
branches:
  - main
  - { name: next, prerelease: alpha, channel: demo }
  - 1.x.x
types:
  docs: { release: false, section: Documentation }
  deps: { release: patch, section: Dependencies }
  perf: false
breaking: minor
changelog:
  file: docs/CHANGELOG.md
```

The first line is optional: it gives completion and validation in editors that support
[yaml-language-server](https://github.com/redhat-developer/yaml-language-server) (VS Code, JetBrains).
The schema is published by [release-gen][release-gen-schema], the action that implements it

## Keys

| key             | default                             | purpose                                                |
|-----------------|-------------------------------------|--------------------------------------------------------|
| `branches`      | `N.x.x`, `main`, `next` as `beta`   | release branches, see [prereleases][prereleases]       |
| `types`         | [built-in types](#built-in-types)   | commit type -> version bump and release notes section  |
| `rules`         | none                                | version bump by scope (and type), for the rare case    |
| `breaking`      | `major`                             | bump of a breaking change: `major`, `minor` or `patch` |
| `tag-format`    | `v${version}`                       | git tag format, `${version}` for bare tags             |
| `floating-tags` | `true`                              | release `1.2.4` also releases `1.2`, `1` and `latest`  |
| `changelog`     | `CHANGELOG.md`, title `# Changelog` | changelog file and its first line, `false` disables it |

A key that is not in the schema fails the release: a typo must not fall back to a default silently

### branches

A list of branch names or objects, same shape as semantic-release `branches`:

| field        | purpose                                                                                     |
|--------------|---------------------------------------------------------------------------------------------|
| `name`       | branch name, a glob is allowed (`+([0-9])?(.{+([0-9]),x}).x` matches `1.x.x` and `1.2.x`)   |
| `channel`    | release channel: a git tag that moves on each release, `false` disables it                  |
| `prerelease` | prerelease branch: `true` uses the branch name as suffix (`2.0.0-next.1`), a string sets it |
| `range`      | version range of a maintenance branch with an arbitrary name, ex: `1.x.x`                   |

A branch named `N.x.x` or `N.N.x` is a maintenance branch w/o `range`.
The channel of a branch defaults to its name, except the first release branch (`main`) whose channel is `latest`.
Details and examples: [maintenance releases][maintenance-releases], [prereleases][prereleases],
[floating tags][floating-tags]

### types

A map: commit type (the prefix before `:` or `(scope):`) to what the commit means for the release:

| field     | values                             | purpose                                                     |
|-----------|------------------------------------|-------------------------------------------------------------|
| `release` | `major`, `minor`, `patch`, `false` | version bump the commit calls for, `false` for none         |
| `section` | string                             | section of the release notes and changelog, absent = hidden |

`<type>: false` is a shorthand that removes the type (no bump, hidden), ex: `perf: false`.
A commit of a type that is not in the map (or with no type at all) is not released and not shown.
A breaking change (`!` after the type or a `BREAKING CHANGE:` footer) is released as `breaking` says
and shown under "BREAKING CHANGES" whatever its type.
The highest bump over all commits since the last release wins

### rules

A list of `{ type, scope, release }`: `scope` and `release` are required, `type` is optional
(w/o it the rule covers the scope under any type).
A commit that matches a rule (all given fields equal) takes the highest `release` among the rules it matches
instead of the `release` of its type. Its section still comes from `types`.
Example: dependency updates by Dependabot are `build(deps):`, released as minor in a library that re-exports them:

```yaml
rules:
  - { type: build, scope: deps, release: minor }
```

### changelog

`file` is the changelog path, `title` its first line. `changelog: false` disables the changelog, the release notes
still go to the GitHub release (if input `release-gh` is `true`)

## Built-in types

| type                                       | release | section             |
|--------------------------------------------|---------|---------------------|
| `feat`                                     | minor   | Features            |
| `fix`                                      | patch   | Bug Fixes           |
| `perf`                                     | patch   | Performance         |
| `revert`                                   | patch   | Reverts             |
| `build`                                    | patch   | Dependencies update |
| `docs`                                     | patch   | Documentation       |
| `misc`                                     | patch   | Miscellaneous       |
| `chore`, `refactor`, `test`, `ci`, `style` | patch   | Miscellaneous       |

Sections appear in the release notes in this order, "BREAKING CHANGES" first.
`misc` is the recommended type for a change that is none of the others (refactoring, small improvement);
the standard conventional types of the last row are accepted so that such a commit is still released

## Precedence

Four layers from highest to lowest priority, a key is taken from the highest layer that sets it:

1. GH action inputs with the same meaning as a key (`tag-format`, `floating-tags`, `changelog-file`, `changelog-title`).
   In 6.x they have defaults in `action.yml`, so they always win: set these four by input.
   v7 removes the inputs, then their keys in `.release.yml` take effect
2. file `.release.yml` of the repository
3. input `config` (the company defaults of a wrapper action)
4. built-in defaults

Exception: `types` is merged per type across the layers, so a repository adds or changes one type
w/o repeating the table (`<type>: false` removes a type set by a lower layer)

The effective configuration (all layers merged) is printed in the log at the start of the release.
Input `dry-run: true` prints also the next version and the release notes and stops before anything is published,
committed or tagged: use it in a PR workflow to check a configuration change

## Migration from .releaserc.json

Before 6.4 the configuration was a subset of semantic-release: `.releaserc.json` and inputs `release-branches`,
`release-plugins`. In 6.x both are still read, converted and printed as the equivalent `.release.yml` in the log
and the step summary, with a deprecation warning: copy it into the repository (or the wrapper's `config` input).
v7 removes the old format, these two inputs and the four inputs of the [precedence](#precedence) list:
each fails the release with a hint while still set

| semantic-release                                         | `.release.yml`                                         |
|----------------------------------------------------------|--------------------------------------------------------|
| `branches`                                               | `branches`, same shape                                 |
| `tagFormat`                                              | `tag-format`                                           |
| `commit-analyzer` `releaseRules` by `type`               | `types.<type>.release`                                 |
| `releaseRules` with `scope` (or other fields)            | `rules`                                                |
| `release-notes-generator` `presetConfig.types`           | `types.<type>.section`, `hidden: true` -> no `section` |
| `repositoryUrl`                                          | dropped: the `origin` remote                           |
| `preset`, `linkCompare`, `linkReferences`, other plugins | dropped: `conventionalcommits` and GitHub links always |

[best-practices-wrapper]: ./best-practices.md#company-specific-gha-release-wrapper
[conventional-commits]: ./features/conventional-commits.md
[floating-tags]: ./features/floating-tags.md
[maintenance-releases]: ./features/maintenance-release.md
[prereleases]: ./features/prerelease.md
[release-gen-schema]: https://github.com/agilecustoms/release-gen/blob/main/release.schema.json
