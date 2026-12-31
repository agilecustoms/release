# Troubleshooting

All errors are grouped by steps of release action:
1. Validate
2. Release generation
3. Login in AWS / Google Cloud
4. Prepare
5. Publish artifacts
6. Git push
7. GitHub release
8. Print summary

## 2. Release generation

**New version is not generating**

possible reasons:
- you forgot to add any conventional commit message tag (e.g. `feat:`, `fix:`, etc.)
- perhaps you used conventional commit(s), but none of them bump a version, like `docs: update README.md`.
You either need to change it OR change configuration to make patch bump on 'docs:',
see [Conventional Commits](./features/conventional-commits.md) for details
- you did 'squash' commits and forgot to add a conventional commit message to the squashed commit

## 5. Publish artifacts

Error: `<version> is already in CodeArtifact, published by a release run that failed after it`
(for npmjs: `is already on npm`)<br>
Reason: an earlier run published this version and failed before the git push, and the registry never takes a version twice<br>
Solution: "Re-run failed jobs" of that run or release the next version, see [Idempotency](./features/idempotency.md)

Error: `AccessDeniedException` in the step "npm publish to CodeArtifact"<br>
Reason: IAM role from `aws-role` has no permissions for CodeArtifact<br>
Solution: see the permissions in [AWS CodeArtifact npm](./artifact-types/aws-codeartifact-npm.md)

## 6. Git push

Error: GH013: Repository rule violations found for refs/heads/_branch-name_<br>
Reason: You're trying to release from a protected branch, while using default token with `permissions: contents: write`
OR you're using a PAT, but it has not enough permissions to push to the branch<br>
Solution: Use fine-grained PAT with `Contents "Read and write"` or classic PAT with `repo` scope.
PAT must be issued by a person who has permission to bypass the branch protection rules