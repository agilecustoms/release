# publish in npmjs

**As of Aug 2025 only public npmjs repositories are supported (private is available, but not tested!)**

_Note: all examples use shared patterns: two workflows: Build and Release
— covered in [Best practices][best-practices]; "release" GitHub environment
— covered in [Authorization and security](../authorization.md)_

## Public NPM package

Example: [envctl](../examples/envctl) — it is from the AgileCustoms repository with all code removed,
only workflows left.
GitHub repository is private but published as public NPM package `@agilecustoms/envctl`

```
<repo root>
├── .github/
├── dist/           <-- _NOT_ stored in git
│   └── ...         <-- compiled .js files
├── src/
│   ├── ...
│   └── index.ts
├── action.yml
├── package.json    <-- field "files" references to "dist"
└── tsconfig.json
```

Also, this repository is a GH action. It acts as a wrapper for npm cli app, thus file `action.yml`.
`envctl` is an NPM package, not "all-in-one" JS file, so installation assumes pulling all dependencies.
To make it faster, I use cache in `action.yml` file:

```yaml
- name: Cache global npm
  uses: actions/cache@v6
  with:
    path: ~/.npm
    key: npm-global-${{ runner.os }}-envctl-cache-key-0.23.13
```

Cache needs to be updated on every release, so I use `pre-publish-script` to update version in `action.yml` file

```yaml
jobs:
  # ...
  Release:
    needs: Build
    permissions:
      contents: read
      id-token: write # for OIDC auth to npmjs, see https://docs.npmjs.com/trusted-publishers
    # ...
    steps:
      # ...
      - name: Download artifacts
        uses: actions/download-artifact@v8
        with:
          path: dist

      - name: Release
        uses: agilecustoms/release@v7
        with:
          npm-publish: true
          pre-publish-script: sed -i -E "s/(envctl-cache-key-)[^\n]+/\1$version/" "action.yml"
          app-client-id: ${{ vars.RELEASE_APP_CLIENT_ID }}
          app-private-key: ${{ secrets.RELEASE_APP_PRIVATE_KEY }}
```

The action uses the Node and npm of the job. Trusted publishing needs npm 11.5.1+ and Node 22.14+:
current `ubuntu-latest` and `ubuntu-slim` have them, on another runner add a step before `Release`:

```yaml
- name: Setup Node
  uses: actions/setup-node@v7
  with:
    node-version: 24
```

When a developer merges a PR, the Release workflow is triggered:
1. Build and Release can be organized as two jobs in the same workflow or as two separate workflows,
   see [Best practices][best-practices-build-and-release]
2. Build job compiles TypeScript in JavaScript in directory `dist` and uploads entire `dist` as an artifact
3. Release job downloads the artifact and calls `agilecustoms/release` action, then action:
   1. generate the next version based on commit messages
   2. call `pre-publish-script` with this version to update cache key in `action.yml`
   3. update version in `package.json` (npm publishes this version, so `npm-publish: true` with
      `update-version-in-manifest: false` fails right after the version generation)
   4. run `npm publish` to publish package in npmjs
   5. push commit and tags to the remote repository

[best-practices]: ../best-practices.md
[best-practices-build-and-release]: ../best-practices.md#build-and-release
