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

## npm

npm keeps every published version and labels (npm calls them dist-tags) that point to one version each.
`npm install my-package` installs the version of the label `latest`, `npm install my-package@<label>` of another label.
A release moves the label of its channel: `latest` on `main`, the channel on any other branch.
So a maintenance release (`1.5.6` from `1.x.x`) doesn't touch `latest`: `npm install my-package` still gets `2.1.0`

The channel of a branch w/o `channel` is its name. npm refuses a label that looks like a version range
(`1.x.x`, `1.x`, `1.5.x`: `npm install my-package@1.x` already means "the newest 1.x version"),
so such a channel gets the prefix `release-`:

| branch                                | npm label       | install the newest maintenance release   |
|---------------------------------------|-----------------|------------------------------------------|
| `1.x.x`                               | `release-1.x.x` | `npm install my-package@release-1.x.x`   |
| `{ name: 1.x.x, channel: legacy }`    | `legacy`        | `npm install my-package@legacy`          |
| `{ name: support, range: 1.x.x }`     | `support`       | `npm install my-package@support`         |

A version range works for every branch: `npm install my-package@1.x` installs the newest published `1.x` version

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
