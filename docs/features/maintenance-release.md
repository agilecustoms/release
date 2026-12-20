# Maintenance release

_This document assumes you use [version generation][version-generation] mode "conventional commits"
or "version bump".
"explicit version" does not provide any help with respect to maintenance versions,
all you get is just [floating tags][floating-tags]_

Maintenance release is a release from a branch with a version range.
A range can be reflected in branch name like `N.x.x` or `N.N.x` (where `N` is a number)
OR branch may have an arbitrary name but assigned `range` (see examples below).
In both cases, the maintenance branch needs to be explicitly configured.
Configure it in the `branches` key of `.release.yml` (or the `config` input), see [configuration](../configuration.md)

Additionally, make sure your release workflow (e.g. `.github/workflows/release.yaml`)
is triggered on this maintenance branch (use `1.x.x` for example):
```yaml
on:
  push:
    branches:
      - main
      - 1.x.x
```

A maintenance release is a GitHub release too, but it is not marked "Latest":
a release lower than the latest GitHub release (`1.5.6` after `2.1.0`) keeps `2.1.0` the latest

## Example 1. Branch 1.x.x

Imagine current development in `main` branch and previous version in `1.x.x` branch,
and you use [conventional commits](./conventional-commits.md) or [version bump][version-generation-version-bump]

You need to place a file `.release.yml` in the repo root with the following content:
```yaml
branches:
  - main
  - 1.x.x
```

This will allow to release versions in range `1.0.0 <= .. < 2.0.0` from `1.x.x` branch

## Example 2. Branch with assigned range

For **non-standard** maintenance branch name, like `support`, you need following `.release.yml`:
```yaml
branches:
  - main
  - { name: support, range: 1.x.x }
```

## Example 3. Release channels

In this example we have "patch" maintenance branch `1.5.x` with versions in range `1.5.0 <= .. < 1.6.0`.
And it has a release channel `legacy`, so that git tag `legacy` moves on every release.
See [floating tags][floating-tags] for details
```yaml
branches:
  - main
  - { name: 1.5.x, channel: legacy }
```

[floating-tags]: ./floating-tags.md
[version-generation]: ./version-generation.md
[version-generation-version-bump]: ./version-generation.md#version-bump
