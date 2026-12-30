# Use cases

- [No artifacts, just git tags](./git.md)
- [Publish in AWS S3](./aws-s3.md)
- [Publish in AWS ECR](./aws-ecr.md)
- [Publish in Google Artifact Registry](./gcp-artifact-registry.md)

## Language-specific Software packages

| Language   | Tool   | Publish in                                               |
|------------|--------|----------------------------------------------------------|
| java       | maven  | ✅ [AWS CodeArtifact](./aws-codeartifact-maven.md)       |
| javascript | npm    | ✅ [npmjs.com](./npmjs.md)                               |
| javascript | npm    | ✅ [AWS CodeArtifact](./aws-codeartifact-npm.md)         |
| python     | poetry | ⚪ just update version in `pyproject.toml`               |
| python     | uv     | ⚪ just update version in `pyproject.toml` and `uv.lock` |
