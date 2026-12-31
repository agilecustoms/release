# AGENTS.md

`README.md` is its public page (GitHub, Marketplace): only user-facing content goes there, internals are here

## Tech summary

- Language: YAML composite action, multi-line steps are Bash scripts in `scripts/`.
  Delegates to *release-gen* (version, notes), *publish-s3* (S3 upload), *setup-maven-codeartifact* (Maven)
- Runtime: GitHub Actions runner
- Artifact: git tag `v{version}` and floating tags `v{major}`, `v{major}.{minor}`, created by CI on push to `main`.
  Branch `next` is the prerelease channel

## Context

Private agilecustoms repos use it via wrapper *gha-release*, which points to `agilecustoms/release@next`

## How it works

| Path                          | What                                                                               |
|-------------------------------|------------------------------------------------------------------------------------|
| `action.yml`                  | inputs and steps grouped by phases: validate, generate, login, publish, git push   |
| `scripts/*.sh`                | multi-line steps; each script header lists its inputs (env) and outputs            |
| `test/scripts.test.sh`        | unit tests of scripts with stubbed CLIs (`gh`), `make test`                        |
| `.github/workflows/build.yml` | CI jobs: `Validate`, `Unit`, `Input-Validation`, `E2E-*`, `Test` (gate), `Release` |
| `README.md`                   | features, inputs/outputs tables                                                    |
| `docs/`                       | artifact types, features, authorization; `docs/examples/`: copies of real repos    |

## Script and step names

A script that publishes an artifact is named `{tool}-{action}-{target}.sh` (ex: `npm-publish-npmjs.sh`,
`docker-push-ecr.sh`), the common part of several targets is `{tool}-{action}.sh` (ex: `npm-publish.sh`).
Its step in `action.yml` is named the same way: `{tool} {action} to {target}` (ex: `npm publish to npmjs`)

## Change together

- README inputs table must match `action.yml` inputs (names,
  defaults; code-level defaults are explained in the description)
- a new input or artifact type also updates: README (inputs, "Artifact types" table), `docs/artifact-types/`,
  `docs/features/dev-release.md` (inputs respected by dev-release), `docs/features/idempotency.md`,
  `docs/troubleshooting.md` (steps)
- new artifact type checklist: `docs/contribution.md`.
  After the first real release with a new feature add a row in `docs/test-coverage.md`
- examples in `docs/examples/` are based on real repos (env-api, tt-web, envctl, java-parent,
  gha-release), but show the best current practice, not an exact copy: when a new version appears
  (action, runtime, library: ex Node, Java, `setup-uv`), update examples and docs right away,
  even if the real repo is behind. When a real repo changes how it releases,
  check that the example and the doc text about it still agree.
  Examples call `agilecustoms/release@v7` with explicit inputs
  (or `mycompany/gha-release`), not agilecustoms internals
- a high-level rule (best-practices.md, authorization.md, README) and a specific doc must agree: fix both or neither

## Action versions

`action.yml` pins every action it uses to an exact version (`agilecustoms/release-gen@v7.0.0`, not `@v7`
or a branch): a release of this action is reproducible, and a release of a dependency never changes it.
A bump is an explicit commit (`build(deps):`). The one floating pin allowed is `@beta`, on `next` only,
while a prerelease of a dependency is being tested (ex: `release-gen@beta` before its 7.0.0)

## Development

`make lint-gha lint-sh` (actionlint on workflows, shellcheck on `scripts/*.sh`),
`make test` (scripts with stubbed CLIs), all targets are in [Makefile](Makefile).
Before finishing a change, run it and check that `action.yml` and workflows are valid YAML.
E2E tests run only in CI (they release into a local sandbox repo)

## Release procedure

The action is public, others depend on it: make changes following the release procedure in
[docs/contribution.md](docs/contribution.md) (branch `next`, major version and migration guide for breaking changes)
