# Conventional commits

`agilecustoms/release` action supports [3 modes of version generation](./version-generation.md).
This chapter describes the default mode — "conventional commits"

"conventional commits" mode follows [Conventional Commits](https://www.conventionalcommits.org/en/v1.0.0) specification.
It takes the latest [SemVer](https://semver.org) tag and analyzes commit messages
to determine the next version following these rules:
- commit with `feat!:` prefix (or a `BREAKING CHANGE:` footer) ⇒ increment a major version
- commit with `feat:` prefix ⇒ increment a minor version
- commit with `fix:`, `perf:`, `docs:`, `build:`, `misc:` or another built-in prefix ⇒ increment a patch version

If a PR has no commit bumping a version, the `agilecustoms/release` action exits with error

Besides version bumping, conventional commits are reflected in GH Release and CHANGELOG.md.
A prefix may carry a scope: `fix(parser): ...` is shown as **parser:** in its section

| prefix                                          | version bump      | GH Release and CHANGELOG.md sections | Description                                    |
|-------------------------------------------------|-------------------|--------------------------------------|------------------------------------------------|
| `feat!:`                                        | major             | Features  and  BREAKING CHANGES      | Breaking change OR just first major release    |
| `feat:`                                         | minor             | Features                             | New feature                                    |
| `fix:`                                          | patch             | Bug Fixes                            | Bug fix                                        |
| `perf:`                                         | patch             | Performance                          | Performance improvement                        |
| `revert:`                                       | patch             | Reverts                              | Revert of a commit                             |
| `build:`                                        | patch             | Dependencies update                  | Dependencies, build tooling                    |
| `docs:`                                         | patch             | Documentation                        | Documentation                                  |
| `misc:`                                         | patch             | Miscellaneous                        | Anything else: refactoring, small improvements |
| `chore:`, `refactor:`, `test:`, `ci:`, `style:` | patch             | Miscellaneous                        | Standard types, same as `misc:`                |
| _no prefix_                                     | _no version bump_ | _not in GH release / CHANGELOG.md_   | Discouraged, but allowed                       |

This is a default (out of the box) behavior, see [built-in types][built-in-types]. You can configure:
- additional prefixes (such as `deps:`)
- mute default ones (for example, do not use `perf:` prefix)
- map prefixes to different version bumps (for example, make `docs:` not bump a version)
- customize sections in GH Release and CHANGELOG.md, for example, group `fix:` and `perf:` under "Bug Fixes" section

**Configuration** is the `types` key of `.release.yml` or of the `config` input, see [configuration][configuration]

## Custom configuration example

Let's consider an example with custom commit types and sections in Release notes, in file `.release.yml`:

```yaml
types:
  perf: false
  docs: { release: false, section: Documentation }
  fix: { release: patch, section: Fixes }
  deps: { release: patch, section: Dependencies }
```
In this example:
- `perf:` type is disabled, if I ever need it, will just include in `feat:` or `fix:`
- `docs:` is shown in the release notes but does not release on its own
- `fix:` keeps its bump, its section is renamed
- `deps:` introduced for dependency updates. Dependabot commits are `build(deps):` by default,
  so use this type only if you set it in your Dependabot config

Only the types you change are listed: the other built-in types stay as they are

Use prefixes in commit messages as per [conventionalcommits](https://www.conventionalcommits.org/en/v1.0.0/):
```text
misc: minor improvements
fix: bug fix
deps: update dependencies
```

⇒ new patch version. Release notes (and/or changelog) will have sections "Fixes",
"Dependencies" and "Miscellaneous"

**Conclusion**. If you have many repositories that need to follow the same release pattern,
put the same YAML into the `config` input of your own composite GH action — a wrapper for `agilecustoms/release`,
and use *your GH Action* in all projects, see [example](../examples/gha-release/action.yml).
A repository that needs a difference adds a `.release.yml` with just that difference

[built-in-types]: ../configuration.md#built-in-types
[configuration]: ../configuration.md
