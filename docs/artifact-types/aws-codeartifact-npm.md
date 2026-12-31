# publish in AWS CodeArtifact npm repository

_Note: all examples use shared patterns: two workflows: Build and Release
— covered in [Best practices][best-practices]; "release" GitHub environment and AWS IAM authorization
— covered in [Authorization and security][authorization-and-security]_

## Private npm package

For a package that only your organization can install, ex: code shared by several services

```
<repo root>
├── .github/
├── dist/           <-- _NOT_ stored in git
│   └── ...         <-- compiled .js files
├── src/
└── package.json    <-- field "files" references to "dist"
```

```yaml
jobs:
  # ...
  Release:
    needs: Build
    environment: release
    permissions:
      contents: read
      id-token: write # to assume AWS role via OIDC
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
          aws-account: ${{ vars.AWS_ACCOUNT_DIST }}
          aws-codeartifact-domain: mycompany
          aws-codeartifact-npm: true
          aws-region: us-east-1
          aws-role: 'ci/publisher'
          app-client-id: ${{ vars.RELEASE_APP_CLIENT_ID }}
          app-private-key: ${{ secrets.RELEASE_APP_PRIVATE_KEY }}
```

Besides the release workflow, the next infrastructure pieces must be aligned:
1. There should be an IAM role (`ci/publisher`) which can be assumed by GitHub Actions via OIDC,
   see [Authorization and security][authorization-and-security]
2. The role's policy should allow `codeartifact:GetAuthorizationToken`, `codeartifact:GetRepositoryEndpoint`,
   `codeartifact:ReadFromRepository`, `codeartifact:PublishPackageVersion`, `codeartifact:PutPackageMetadata`
   and `sts:GetServiceBearerToken`. You can use Terraform module [ci-publisher][ci-publisher]
3. You need to have a CodeArtifact _domain_ and _repository_ created in the account `aws-account`.
   The action expects the repository name `npm`, set another one with `aws-codeartifact-repository`

No `.npmrc` and no `publishConfig.registry` are needed: the action gets the repository endpoint and a token (15 minutes),
and they win over the registry set in the project. The runner needs Node, AWS CLI and `jq`:
`ubuntu-latest` and `ubuntu-slim` have them

The version in `package.json` is the one that gets published, so `aws-codeartifact-npm: true` with
`update-version-in-manifest: false` fails right after the version generation.
The release channel becomes the npm dist-tag, same as in [npmjs](./npmjs.md)

`npm-publish: true` can be set together with `aws-codeartifact-npm: true`: the package goes to both registries.
`aws-codeartifact-maven` can't: a repo publishes one library, either maven or npm

## Dev-release

Not supported: npm takes only SemVer versions, see [Dev release](../features/dev-release.md#supported-artifact-types)

[authorization-and-security]: ../authorization.md
[best-practices]: ../best-practices.md
[ci-publisher]: https://registry.terraform.io/modules/agilecustoms/ci-publisher/aws/latest
