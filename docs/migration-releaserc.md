# Migration from .releaserc.json

Before 6.4 the configuration was a subset of semantic-release: `.releaserc.json` and inputs `release-branches`,
`release-plugins`; `tag-format`, `floating-tags`, `changelog-file` and `changelog-title` were inputs too.
v7 reads none of them: `.releaserc.json` in the repository fails the release with a hint, the inputs are gone
(a value still passed is ignored with a warning). The format of `.release.yml` is in
[configuration](./configuration.md), the full list of removed inputs and the steps are in [MIGRATION.md](./MIGRATION.md)

## Automatic conversion

Release once with `agilecustoms/release@v6`: it prints the equivalent `.release.yml` in the log
and the step summary with a deprecation warning. Copy it into the repository (or the wrapper's `config` input),
delete `.releaserc.json`, move the inputs to their keys, then switch to v7

## Mapping

| semantic-release                                         | `.release.yml`                                         |
|----------------------------------------------------------|--------------------------------------------------------|
| `branches`                                               | `branches`, same shape                                 |
| `tagFormat`                                              | `tag-format`                                           |
| `commit-analyzer` `releaseRules` by `type`               | `types.<type>.release`                                 |
| `releaseRules` with `scope` (or other fields)            | `rules`                                                |
| `release-notes-generator` `presetConfig.types`           | `types.<type>.section`, `hidden: true` -> `false`      |
| `repositoryUrl`                                          | dropped: the `origin` remote                           |
| `preset`, `linkCompare`, `linkReferences`, other plugins | dropped: `conventionalcommits` and GitHub links always |
