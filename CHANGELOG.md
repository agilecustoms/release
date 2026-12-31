# Changelog

## [7.1.0-beta.2](https://github.com/agilecustoms/release/compare/v7.1.0-beta.1...v7.1.0-beta.2) (2026-12-31)

### Documentation

* npm-publish.sh header: who calls it, what REGISTRY_NAME changes ([aee536b](https://github.com/agilecustoms/release/commit/aee536b3291dc90f79696db87e968f63da063a1c))

### Miscellaneous

* one input aws-codeartifact-repository for maven and npm ([5ceb5f1](https://github.com/agilecustoms/release/commit/5ceb5f1f3b6564f88e2248c09ed574abd559d16c))
* publish scripts are named {tool}-{action}-{target}.sh ([0caa877](https://github.com/agilecustoms/release/commit/0caa877522c0e0423a76b724d63fe162fc79a2ce))
* publish steps are named as their scripts: {tool} {action} to {target} ([0843078](https://github.com/agilecustoms/release/commit/0843078ae0be36eb905bc3c75e1e54f633554208))
* split npm publish scripts: common npm-publish.sh, one entrypoint per registry ([cb41f2f](https://github.com/agilecustoms/release/commit/cb41f2f158feccbf43af3349f08770b127df8e46))


## [7.1.0-beta.1](https://github.com/agilecustoms/release/compare/v7.0.1-beta.1...v7.1.0-beta.1) (2026-12-30)

### Features

* publish npm package to AWS CodeArtifact ([cce7133](https://github.com/agilecustoms/release/commit/cce713301c023c6045f2baf930b124c7e2cc3411))


## [7.0.1-beta.1](https://github.com/agilecustoms/release/compare/v7.0.0...v7.0.1-beta.1) (2026-12-26)

### Miscellaneous

* release@v7 instead of the beta channel ([3e4b2b2](https://github.com/agilecustoms/release/commit/3e4b2b2294fed323c930a563173418fa7fd68ead))


## [7.0.0](https://github.com/agilecustoms/release/compare/v6.4.0...v7.0.0) (2026-12-26)

### ⚠ BREAKING CHANGES

* dev-branch-prefix input removed, key of .release.yml
* update-version-in-manifest input removed, key of .release.yml
* release-gh input removed, key release-gh of .release.yml
* npm-visibility input removed, npm takes the access from publishConfig.access of package.json
* python-version input removed, it was never used
* no Node 24 setup, npm steps use the Node of the job
* default java-version is 25
* inputs release-branches, release-plugins, release-channel, tag-format, floating-tags, changelog-file, changelog-title and env GH_TOKEN removed

### Features

* default java-version is 25 ([98d30b3](https://github.com/agilecustoms/release/commit/98d30b31e448b80309a78c83be8ee76caf840548))
* default python-version is 3.15 ([33f3583](https://github.com/agilecustoms/release/commit/33f3583613ca752267c69223b1a02ae72d57b273))
* dev-branch-prefix input removed, key of .release.yml ([e3c6b3e](https://github.com/agilecustoms/release/commit/e3c6b3e168db26032e3142834fa41d0c1c50639f))
* inputs release-branches, release-plugins, release-channel, tag-format, floating-tags, changelog-file, changelog-title and env GH_TOKEN removed ([0330d03](https://github.com/agilecustoms/release/commit/0330d034c14d9ad0bf72c93a65da89f55cfb1a0e))
* no Node 24 setup, npm steps use the Node of the job ([f446551](https://github.com/agilecustoms/release/commit/f44655187cad06fd118abc6717c79f901094770b))
* npm-visibility input removed, npm takes the access from publishConfig.access of package.json ([f92215c](https://github.com/agilecustoms/release/commit/f92215c1bd1fb6a86fca8311f532147cd1b67c05))
* output prerelease, true for a release from a prerelease branch ([0a8c4f6](https://github.com/agilecustoms/release/commit/0a8c4f64783ffa8e04466910010cb281db41b42d))
* python-version input removed, it was never used ([69b4bf5](https://github.com/agilecustoms/release/commit/69b4bf5a38e6c22f2df80df932de39952a350e77))
* release-gh input removed, key release-gh of .release.yml ([af57d90](https://github.com/agilecustoms/release/commit/af57d903d5b7fb8219b4243dfe6a58ba2a1a8231))
* release-gh read from the config output of release-gen, which runs on every release ([803522f](https://github.com/agilecustoms/release/commit/803522f1ef294e4cd2b3631c0820747c9540ca14))
* update-version-in-manifest input removed, key of .release.yml ([c8985f5](https://github.com/agilecustoms/release/commit/c8985f5400994f2c07bdf1abcbb93c11b9c84674))

### Bug Fixes

* a maintenance release is not marked latest on GitHub ([3215b1f](https://github.com/agilecustoms/release/commit/3215b1fa4bfdcdb6440fd2f08d26054dd1c25869))
* branch moved during a release that published to npm or CodeArtifact: say the newer run fails, release the next version ([30a85a0](https://github.com/agilecustoms/release/commit/30a85a04257762117036c0d625d0ee78478c4db0))
* clear error for pom.xml w/o mvnw on a runner w/o Maven (ubuntu-slim) ([7bc70b9](https://github.com/agilecustoms/release/commit/7bc70b9e32354e5aa79e4467646a32d86320fb39))
* hint to release the next version when npm or CodeArtifact already has it (failed release, branch moved) ([ee15b53](https://github.com/agilecustoms/release/commit/ee15b531d154dfddbd7afdc8ee84f758da7d667e))
* long release notes test, pass the notes as a file (Linux limits one env variable to 128 KB) ([53d7147](https://github.com/agilecustoms/release/commit/53d71475fe04aee9de0381695bf96232e6d4b4ca))
* no "template is not valid" error after a release-gen failure ([4152aef](https://github.com/agilecustoms/release/commit/4152aefacfc07c42b07969ef3ef21766e9e3da30))
* npm on a maintenance branch failed, the channel 1.x.x is not a valid npm label (now release-1.x.x) ([7228689](https://github.com/agilecustoms/release/commit/72286897e68f05560d3674232b77015b182c32f3))
* npm-publish with update-version-in-manifest false published an old version, now fails fast ([6672f8f](https://github.com/agilecustoms/release/commit/6672f8fe805a1eb231e0daef96e8b4134464f82c))
* prerelease with nothing to commit failed on the git note (no git identity) ([dde154b](https://github.com/agilecustoms/release/commit/dde154b0481fb63f91f7045bcbdbd6f7fcbcd1d0))
* pyproject.toml version is set only in [project] or [tool.poetry] ([697d6cc](https://github.com/agilecustoms/release/commit/697d6cc2ff579e89678818c1b51cd21fd7808e0e))
* re-run after npm published failed, npm's E409 'previously staged version' wasn't recognized ([f5c899c](https://github.com/agilecustoms/release/commit/f5c899c170197cf04e68de9fb9f516f0c766cd0b))
* release notes over the GitHub limit (125000 characters) failed the GitHub release ([0b830c6](https://github.com/agilecustoms/release/commit/0b830c64e5b57566c9996b2951ee7129d4ff65d2))
* say "already released" when a re-run finds its own release commit on the branch ([395025b](https://github.com/agilecustoms/release/commit/395025bab0b222450ffb590b6a8b222fb4e0983c))

### Build System

* **deps:** bump publish-s3 to v2.2.28 ([53aa3c5](https://github.com/agilecustoms/release/commit/53aa3c5e69e8338f86267f0aaf0435e9c5cd1ebd))
* **deps:** release-gen v7.0.0 instead of the beta channel, setup-maven-codeartifact v2.5.12, publish-s3 v2.2.29 ([d7acaad](https://github.com/agilecustoms/release/commit/d7acaad0018f098835eaf9bee58a97240d2df686))
* lefthook.yml maps changed files to lint and test targets [skip ci] ([8677031](https://github.com/agilecustoms/release/commit/867703174e6a37fc8968008ad919c12e9cc7f5d1))
* lint target renamed to lint-gha lint-sh [skip ci] ([a033180](https://github.com/agilecustoms/release/commit/a033180b6c23aaeda20f9972be4bd47d21e0b8a4))
* release@v6 instead of the beta channel ([ba978d1](https://github.com/agilecustoms/release/commit/ba978d1e0b110487b1641387200745b4ca3ab5e5))

### Documentation

* an existing version tag stops the release before publishing (release-gen 7.0.0-beta.10) ([ad3a323](https://github.com/agilecustoms/release/commit/ad3a323415bc3b76b3f1e574ead5479010c7b7e9))
* new cover image, with Google Cloud and planned artifact types ([c23adc8](https://github.com/agilecustoms/release/commit/c23adc8e2b18b90e0b3a8e072885642671529c90))
* npm scenario results (X65-X69), finding F18 ([32c0924](https://github.com/agilecustoms/release/commit/32c092421a921d9ba949672332506b9bc5cd17a1))
* release@v7 in docs and examples, next publishes prereleases ([7fc54cb](https://github.com/agilecustoms/release/commit/7fc54cb6f1f78e7ef33bfc45dcbeb6a00c6553fd))
* scenario checklist of release v7 testing with results and findings ([133e52f](https://github.com/agilecustoms/release/commit/133e52f92612fb4338ee1a6484f96f164004cf5e))
* scenario checklist, F20 fixed (P17, P19 rerun), no failing or blocked scenarios ([118d8cc](https://github.com/agilecustoms/release/commit/118d8ccc8f5ffefb64a2fbcd9d0b0292ea919ed6))
* scenario test results after the fixes, X/W/S groups, findings F15-F17 ([5fcf3b8](https://github.com/agilecustoms/release/commit/5fcf3b801fb8329f22425eb81619ab4e740c41b6))
* scenario test results, findings F15-F17 fixed, no failing scenarios left ([a604537](https://github.com/agilecustoms/release/commit/a604537be4b27d5caecf3cdd599c65394629f1f4))
* v7 migration guide and npmjs: the action uses the Node of the job, Node 24 is not set up ([ebaa786](https://github.com/agilecustoms/release/commit/ebaa786c60b97ce040235f358cd0fa0bfd9a4463))

### Miscellaneous

* env and with keys of action.yml steps in alphabetical order ([81e9551](https://github.com/agilecustoms/release/commit/81e9551e81d72f9a65f83ff2ae0b36d86c50d121))
* publish to npm and CodeArtifact first, their failures come before S3, ECR and GAR ([8928bd5](https://github.com/agilecustoms/release/commit/8928bd599a9e4cc5d3ca3123a82b6166405fcb49))
* release the "already released" message fix, the previous commit skipped CI ([b54ed13](https://github.com/agilecustoms/release/commit/b54ed13bda2ac45e55902d1316d8599fa4cd07cd))
* release@beta to test release v7 ([9530640](https://github.com/agilecustoms/release/commit/9530640131addaa1e75a6f02414b7d5e366a6858))
* remove the sample git configs of checkout v5 and v6 from misc/ ([d93ec8c](https://github.com/agilecustoms/release/commit/d93ec8cee6ac601bef3a0a98b963913efffcdb2b))


## [7.0.0-beta.29](https://github.com/agilecustoms/release/compare/v7.0.0-beta.28...v7.0.0-beta.29) (2026-12-26)

### Documentation

* new cover image, with Google Cloud and planned artifact types ([c23adc8](https://github.com/agilecustoms/release/commit/c23adc8e2b18b90e0b3a8e072885642671529c90))


## [7.0.0-beta.28](https://github.com/agilecustoms/release/compare/v7.0.0-beta.27...v7.0.0-beta.28) (2026-12-26)

### Build System

* **deps:** release-gen v7.0.0 instead of the beta channel, setup-maven-codeartifact v2.5.12, publish-s3 v2.2.29 ([d7acaad](https://github.com/agilecustoms/release/commit/d7acaad0018f098835eaf9bee58a97240d2df686))
* lefthook.yml maps changed files to lint and test targets [skip ci] ([8677031](https://github.com/agilecustoms/release/commit/867703174e6a37fc8968008ad919c12e9cc7f5d1))
* lint target renamed to lint-gha lint-sh [skip ci] ([a033180](https://github.com/agilecustoms/release/commit/a033180b6c23aaeda20f9972be4bd47d21e0b8a4))

### Documentation

* release@v7 in docs and examples, next publishes prereleases ([7fc54cb](https://github.com/agilecustoms/release/commit/7fc54cb6f1f78e7ef33bfc45dcbeb6a00c6553fd))


## [7.0.0-beta.27](https://github.com/agilecustoms/release/compare/v7.0.0-beta.26...v7.0.0-beta.27) (2026-12-20)

### Documentation

* scenario checklist, F20 fixed (P17, P19 rerun), no failing or blocked scenarios ([118d8cc](https://github.com/agilecustoms/release/commit/118d8ccc8f5ffefb64a2fbcd9d0b0292ea919ed6))


## [7.0.0-beta.26](https://github.com/agilecustoms/release/compare/v7.0.0-beta.25...v7.0.0-beta.26) (2026-12-20)

### Bug Fixes

* npm on a maintenance branch failed, the channel 1.x.x is not a valid npm label (now release-1.x.x) ([7228689](https://github.com/agilecustoms/release/commit/72286897e68f05560d3674232b77015b182c32f3))


## [7.0.0-beta.25](https://github.com/agilecustoms/release/compare/v7.0.0-beta.24...v7.0.0-beta.25) (2026-12-20)

### Bug Fixes

* branch moved during a release that published to npm or CodeArtifact: say the newer run fails, release the next version ([30a85a0](https://github.com/agilecustoms/release/commit/30a85a04257762117036c0d625d0ee78478c4db0))


## [7.0.0-beta.24](https://github.com/agilecustoms/release/compare/v7.0.0-beta.23...v7.0.0-beta.24) (2026-12-20)

### Build System

* **deps:** bump publish-s3 to v2.2.28 ([53aa3c5](https://github.com/agilecustoms/release/commit/53aa3c5e69e8338f86267f0aaf0435e9c5cd1ebd))


## [7.0.0-beta.23](https://github.com/agilecustoms/release/compare/v7.0.0-beta.22...v7.0.0-beta.23) (2026-12-20)

### Bug Fixes

* re-run after npm published failed, npm's E409 'previously staged version' wasn't recognized ([f5c899c](https://github.com/agilecustoms/release/commit/f5c899c170197cf04e68de9fb9f516f0c766cd0b))


## [7.0.0-beta.22](https://github.com/agilecustoms/release/compare/v7.0.0-beta.21...v7.0.0-beta.22) (2026-12-20)

### Bug Fixes

* hint to release the next version when npm or CodeArtifact already has it (failed release, branch moved) ([ee15b53](https://github.com/agilecustoms/release/commit/ee15b531d154dfddbd7afdc8ee84f758da7d667e))


## [7.0.0-beta.21](https://github.com/agilecustoms/release/compare/v7.0.0-beta.20...v7.0.0-beta.21) (2026-12-20)

### Miscellaneous

* publish to npm and CodeArtifact first, their failures come before S3, ECR and GAR ([8928bd5](https://github.com/agilecustoms/release/commit/8928bd599a9e4cc5d3ca3123a82b6166405fcb49))


## [7.0.0-beta.20](https://github.com/agilecustoms/release/compare/v7.0.0-beta.19...v7.0.0-beta.20) (2026-12-20)

### Bug Fixes

* npm-publish with update-version-in-manifest false published an old version, now fails fast ([6672f8f](https://github.com/agilecustoms/release/commit/6672f8fe805a1eb231e0daef96e8b4134464f82c))


## [7.0.0-beta.19](https://github.com/agilecustoms/release/compare/v7.0.0-beta.18...v7.0.0-beta.19) (2026-12-20)

### Documentation

* npm scenario results (X65-X69), finding F18 ([32c0924](https://github.com/agilecustoms/release/commit/32c092421a921d9ba949672332506b9bc5cd17a1))


## [7.0.0-beta.18](https://github.com/agilecustoms/release/compare/v7.0.0-beta.17...v7.0.0-beta.18) (2026-12-20)

### Documentation

* scenario test results, findings F15-F17 fixed, no failing scenarios left ([a604537](https://github.com/agilecustoms/release/commit/a604537be4b27d5caecf3cdd599c65394629f1f4))


## [7.0.0-beta.17](https://github.com/agilecustoms/release/compare/v7.0.0-beta.16...v7.0.0-beta.17) (2026-12-20)

### Bug Fixes

* long release notes test, pass the notes as a file (Linux limits one env variable to 128 KB) ([53d7147](https://github.com/agilecustoms/release/commit/53d71475fe04aee9de0381695bf96232e6d4b4ca))
* release notes over the GitHub limit (125000 characters) failed the GitHub release ([0b830c6](https://github.com/agilecustoms/release/commit/0b830c64e5b57566c9996b2951ee7129d4ff65d2))


## [7.0.0-beta.16](https://github.com/agilecustoms/release/compare/v7.0.0-beta.15...v7.0.0-beta.16) (2026-12-20)

### Bug Fixes

* prerelease with nothing to commit failed on the git note (no git identity) ([dde154b](https://github.com/agilecustoms/release/commit/dde154b0481fb63f91f7045bcbdbd6f7fcbcd1d0))


## [7.0.0-beta.15](https://github.com/agilecustoms/release/compare/v7.0.0-beta.14...v7.0.0-beta.15) (2026-12-20)

### Documentation

* scenario test results after the fixes, X/W/S groups, findings F15-F17 ([5fcf3b8](https://github.com/agilecustoms/release/commit/5fcf3b801fb8329f22425eb81619ab4e740c41b6))


## [7.0.0-beta.14](https://github.com/agilecustoms/release/compare/v7.0.0-beta.13...v7.0.0-beta.14) (2026-12-20)

### Bug Fixes

* say "already released" when a re-run finds its own release commit on the branch ([395025b](https://github.com/agilecustoms/release/commit/395025bab0b222450ffb590b6a8b222fb4e0983c))

### Miscellaneous

* release the "already released" message fix, the previous commit skipped CI ([b54ed13](https://github.com/agilecustoms/release/commit/b54ed13bda2ac45e55902d1316d8599fa4cd07cd))


## [7.0.0-beta.13](https://github.com/agilecustoms/release/compare/v7.0.0-beta.12...v7.0.0-beta.13) (2026-12-20)

### Bug Fixes

* no "template is not valid" error after a release-gen failure ([4152aef](https://github.com/agilecustoms/release/commit/4152aefacfc07c42b07969ef3ef21766e9e3da30))


## [7.0.0-beta.12](https://github.com/agilecustoms/release/compare/v7.0.0-beta.11...v7.0.0-beta.12) (2026-12-20)

### Bug Fixes

* clear error for pom.xml w/o mvnw on a runner w/o Maven (ubuntu-slim) ([7bc70b9](https://github.com/agilecustoms/release/commit/7bc70b9e32354e5aa79e4467646a32d86320fb39))


## [7.0.0-beta.11](https://github.com/agilecustoms/release/compare/v7.0.0-beta.10...v7.0.0-beta.11) (2026-12-20)

### Bug Fixes

* pyproject.toml version is set only in [project] or [tool.poetry] ([697d6cc](https://github.com/agilecustoms/release/commit/697d6cc2ff579e89678818c1b51cd21fd7808e0e))

### Miscellaneous

* env and with keys of action.yml steps in alphabetical order ([81e9551](https://github.com/agilecustoms/release/commit/81e9551e81d72f9a65f83ff2ae0b36d86c50d121))


## [7.0.0-beta.10](https://github.com/agilecustoms/release/compare/v7.0.0-beta.9...v7.0.0-beta.10) (2026-12-20)

### Bug Fixes

* a maintenance release is not marked latest on GitHub ([3215b1f](https://github.com/agilecustoms/release/commit/3215b1fa4bfdcdb6440fd2f08d26054dd1c25869))


## [7.0.0-beta.9](https://github.com/agilecustoms/release/compare/v7.0.0-beta.8...v7.0.0-beta.9) (2026-12-20)

### Features

* output prerelease, true for a release from a prerelease branch ([0a8c4f6](https://github.com/agilecustoms/release/commit/0a8c4f64783ffa8e04466910010cb281db41b42d))


## [7.0.0-beta.8](https://github.com/agilecustoms/release/compare/v7.0.0-beta.7...v7.0.0-beta.8) (2026-12-20)

### Documentation

* an existing version tag stops the release before publishing (release-gen 7.0.0-beta.10) ([ad3a323](https://github.com/agilecustoms/release/commit/ad3a323415bc3b76b3f1e574ead5479010c7b7e9))
* scenario checklist of release v7 testing with results and findings ([133e52f](https://github.com/agilecustoms/release/commit/133e52f92612fb4338ee1a6484f96f164004cf5e))


## [7.0.0-beta.7](https://github.com/agilecustoms/release/compare/v7.0.0-beta.6...v7.0.0-beta.7) (2026-12-19)

### Miscellaneous

* release@beta to test release v7 ([9530640](https://github.com/agilecustoms/release/commit/9530640131addaa1e75a6f02414b7d5e366a6858))


## [7.0.0-beta.6](https://github.com/agilecustoms/release/compare/v7.0.0-beta.5...v7.0.0-beta.6) (2026-12-19)

### ⚠ BREAKING CHANGES

* dev-branch-prefix input removed, key of .release.yml

### Features

* dev-branch-prefix input removed, key of .release.yml ([e3c6b3e](https://github.com/agilecustoms/release/commit/e3c6b3e168db26032e3142834fa41d0c1c50639f))


## [7.0.0-beta.5](https://github.com/agilecustoms/release/compare/v7.0.0-beta.4...v7.0.0-beta.5) (2026-12-19)

### ⚠ BREAKING CHANGES

* update-version-in-manifest input removed, key of .release.yml

### Features

* update-version-in-manifest input removed, key of .release.yml ([c8985f5](https://github.com/agilecustoms/release/commit/c8985f5400994f2c07bdf1abcbb93c11b9c84674))


## [7.0.0-beta.4](https://github.com/agilecustoms/release/compare/v7.0.0-beta.3...v7.0.0-beta.4) (2026-12-19)

### Features

* release-gh read from the config output of release-gen, which runs on every release ([803522f](https://github.com/agilecustoms/release/commit/803522f1ef294e4cd2b3631c0820747c9540ca14))


## [7.0.0-beta.3](https://github.com/agilecustoms/release/compare/v7.0.0-beta.2...v7.0.0-beta.3) (2026-12-19)

### ⚠ BREAKING CHANGES

* release-gh input removed, key release-gh of .release.yml
* npm-visibility input removed, npm takes the access from publishConfig.access of package.json
* python-version input removed, it was never used

### Features

* npm-visibility input removed, npm takes the access from publishConfig.access of package.json ([f92215c](https://github.com/agilecustoms/release/commit/f92215c1bd1fb6a86fca8311f532147cd1b67c05))
* python-version input removed, it was never used ([69b4bf5](https://github.com/agilecustoms/release/commit/69b4bf5a38e6c22f2df80df932de39952a350e77))
* release-gh input removed, key release-gh of .release.yml ([af57d90](https://github.com/agilecustoms/release/commit/af57d903d5b7fb8219b4243dfe6a58ba2a1a8231))


## [7.0.0-beta.2](https://github.com/agilecustoms/release/compare/v7.0.0-beta.1...v7.0.0-beta.2) (2026-12-19)

### ⚠ BREAKING CHANGES

* no Node 24 setup, npm steps use the Node of the job

### Features

* no Node 24 setup, npm steps use the Node of the job ([f446551](https://github.com/agilecustoms/release/commit/f44655187cad06fd118abc6717c79f901094770b))


## [7.0.0-beta.1](https://github.com/agilecustoms/release/compare/v6.4.1-beta.1...v7.0.0-beta.1) (2026-12-19)

### ⚠ BREAKING CHANGES

* default java-version is 25
* inputs release-branches, release-plugins, release-channel, tag-format, floating-tags, changelog-file, changelog-title and env GH_TOKEN removed

### Features

* default java-version is 25 ([98d30b3](https://github.com/agilecustoms/release/commit/98d30b31e448b80309a78c83be8ee76caf840548))
* default python-version is 3.15 ([33f3583](https://github.com/agilecustoms/release/commit/33f3583613ca752267c69223b1a02ae72d57b273))
* inputs release-branches, release-plugins, release-channel, tag-format, floating-tags, changelog-file, changelog-title and env GH_TOKEN removed ([0330d03](https://github.com/agilecustoms/release/commit/0330d034c14d9ad0bf72c93a65da89f55cfb1a0e))

### Miscellaneous

* remove the sample git configs of checkout v5 and v6 from misc/ ([d93ec8c](https://github.com/agilecustoms/release/commit/d93ec8cee6ac601bef3a0a98b963913efffcdb2b))


## [6.4.1-beta.1](https://github.com/agilecustoms/release/compare/v6.4.0...v6.4.1-beta.1) (2026-12-19)

### Build System

* release@v6 instead of the beta channel ([ba978d1](https://github.com/agilecustoms/release/commit/ba978d1e0b110487b1641387200745b4ca3ab5e5))


## [6.4.0](https://github.com/agilecustoms/release/compare/v6.3.2...v6.4.0) (2026-12-19)

### Features

* config and dry-run inputs, .release.yml configuration, six inputs deprecated ([f7e2932](https://github.com/agilecustoms/release/commit/f7e2932eb11ea22ceddc5df829cd69f210c83686))

### Build System

* .release.yml replaces .releaserc.json, release@beta ([90a0e67](https://github.com/agilecustoms/release/commit/90a0e671e18e0805d54251e2eedc121c05f5a1d4))
* **deps:** release-gen 6.0.0 pinned exactly, rule: exact versions of all actions (beta only on next while testing) ([e2cc120](https://github.com/agilecustoms/release/commit/e2cc12082b4009270e50909d38e3616e01936691))
* Release job runs on next too, beta prereleases with the channel tag beta ([b5479a0](https://github.com/agilecustoms/release/commit/b5479a0fa238d4a5ccea23724c04e2d77c5a8cbc))
* trigger the release of 6.4.0, the merge of next was a fast-forward onto a [skip ci] commit ([88c10d2](https://github.com/agilecustoms/release/commit/88c10d2cfa6573e1bb19e434bfa5f2dde40b1550))
* trigger the release of 6.4.0, the previous commit message quoted the skip-ci marker ([96cb428](https://github.com/agilecustoms/release/commit/96cb42823c0bc81882307b18acb0cc2bdef661cc))

### Documentation

* .release.yml configuration format replaces .releaserc.json and semantic-release inputs ([41de5f3](https://github.com/agilecustoms/release/commit/41de5f34fa390b29576adf2d61c6883761092bcb))
* built-in defaults as .release.yml, types merged per field, build section is Build System, which type to use ([d46b114](https://github.com/agilecustoms/release/commit/d46b11461190cc436c404a66a510bfe39cbc7e53))
* deprecated inputs, prerelease channel defaults to the branch name, maintenance branches by name ([eb3d9c3](https://github.com/agilecustoms/release/commit/eb3d9c347c8d438e1a7f9f9e2d48df22ff4eaa59))
* explicit prerelease version gets only the channel tag, no floating versions ([af37bf5](https://github.com/agilecustoms/release/commit/af37bf5f56346284acdd91a5fecb34b1968c14e0))

### Miscellaneous

* use release-gen beta channel on the next branch to test release-gen v6 (own implementation, no semantic-release) ([3eab17d](https://github.com/agilecustoms/release/commit/3eab17d47526fa955c48b0e175fec42694722a40))


## [6.4.0-beta.3](https://github.com/agilecustoms/release/compare/v6.4.0-beta.2...v6.4.0-beta.3) (2026-12-19)

### Build System

* **deps:** release-gen 6.0.0 pinned exactly, rule: exact versions of all actions (beta only on next while testing) ([5d30b89](https://github.com/agilecustoms/release/commit/5d30b89aa8b175730b06abd7e15b5f7c7dd2b6c4))


## [6.4.0-beta.2](https://github.com/agilecustoms/release/compare/v6.4.0-beta.1...v6.4.0-beta.2) (2026-12-18)

### Build System

* .release.yml replaces .releaserc.json, release@beta ([18c7158](https://github.com/agilecustoms/release/commit/18c7158baff5e6186103a7cf4d0b5e83c3b5da90))


## [6.4.0-beta.1](https://github.com/agilecustoms/release/compare/v6.3.2...v6.4.0-beta.1) (2026-12-18)

### Dependencies update

* Release job runs on next too, beta prereleases with the channel tag beta ([4e04fdb](https://github.com/agilecustoms/release/commit/4e04fdb9e00180427546bc1a811a681c52565631))

### Documentation

* .release.yml configuration format replaces .releaserc.json and semantic-release inputs ([d15ebcb](https://github.com/agilecustoms/release/commit/d15ebcb83f1b00036932ddcb1c8b6ce740227d2f))
* built-in defaults as .release.yml, types merged per field, build section is Build System, which type to use ([721e102](https://github.com/agilecustoms/release/commit/721e1024ec750fc9a8f8499338a4980a82304580))
* deprecated inputs, prerelease channel defaults to the branch name, maintenance branches by name ([0b22568](https://github.com/agilecustoms/release/commit/0b22568879b4d3012e0e21a9d586527751ea864d))
* explicit prerelease version gets only the channel tag, no floating versions ([1454ad4](https://github.com/agilecustoms/release/commit/1454ad41b646c7a1586746f80bbe6268f2d33c66))

### Features

* config and dry-run inputs, .release.yml configuration, six inputs deprecated ([a45c3ad](https://github.com/agilecustoms/release/commit/a45c3ada9210e87ad0d0c5cccac1bc3576025000))

### Miscellaneous

* use release-gen beta channel on the next branch to test release-gen v6 (own implementation, no semantic-release) ([e1a25ec](https://github.com/agilecustoms/release/commit/e1a25ecbaf9d8603524a7a65589e5c5e62c46d9a))


## [6.3.2](https://github.com/agilecustoms/release/compare/v6.3.1...v6.3.2) (2026-12-16)

### Bug Fixes

* GitHub release from a prerelease branch is marked as prerelease ([e5fd2e0](https://github.com/agilecustoms/release/commit/e5fd2e06ee47d986330120410f2d65c0499f4152))


## [6.3.1](https://github.com/agilecustoms/release/compare/v6.3.0...v6.3.1) (2026-12-16)

### Dependencies update

* release with GitHub App instead of PAT GH_PUBLIC_RELEASES_TOKEN ([bc5a6ba](https://github.com/agilecustoms/release/commit/bc5a6ba339249614ad3c32ea0ef917e4b8a6b055))

### Documentation

* examples release with GitHub App instead of env GH_TOKEN ([589387b](https://github.com/agilecustoms/release/commit/589387bdca40a9b2a821ae3f6001bda972c9a9f1))


## [6.3.0](https://github.com/agilecustoms/release/compare/v6.2.1...v6.3.0) (2026-12-16)

### Documentation

* GitHub App setup, step by step ([176f96e](https://github.com/agilecustoms/release/commit/176f96e14bf8bc959fe4465cf8e915307c45336f))

### Features

* GitHub App and github-token inputs to push, env GH_TOKEN deprecated ([b9ada0c](https://github.com/agilecustoms/release/commit/b9ada0cc4ee5c8d2bad117c2d918113c6a051ded))

### Miscellaneous

* bump release-gen to v5.0.16 and publish-s3 to v2.2.19, fix OIDC link in authorization docs ([4cf69e6](https://github.com/agilecustoms/release/commit/4cf69e68f5206b6e832d89651786a18bc1408af5))
* release-gen reads private repo with job token, checkout may skip persisting credentials ([1650eac](https://github.com/agilecustoms/release/commit/1650eac6aa1c5f9a1771c6b92b452c91010fd8d9))


## [6.2.1](https://github.com/agilecustoms/release/compare/v6.2.0...v6.2.1) (2026-12-15)

### Dependencies update

* .releaserc.json same as gha-release: build: releases a patch, 'Dependencies update' section ([46908bf](https://github.com/agilecustoms/release/commit/46908bf0a7dc9ca9315ce7279a46f64c44386e68))
* make lint (actionlint, shellcheck of scripts), pre-commit hook and CI Validate job run it ([03108b3](https://github.com/agilecustoms/release/commit/03108b3b9efed4a8efdcf071f0b11f0129b55f17))
* test checks use grep with here-string, not a pipe (shellcheck SC2337: grep -q in pipefail races) ([13d114e](https://github.com/agilecustoms/release/commit/13d114e6e265bbd0b74cf99709bbe3d8bd12825d))

### Documentation

* AGENTS.md sections in rule 003 order [skip ci] ([158e958](https://github.com/agilecustoms/release/commit/158e958584659a710fa79a3ff55c9f2d8b6d73f7))
* AGENTS.md w/o description and placeholders rule (in README and code-standards) [skip ci] ([e4d2685](https://github.com/agilecustoms/release/commit/e4d2685b03c03c274426de59f047d1a1fd1d9b23))
* AGENTS.md w/o pointer to shared rules, implicit by directory hierarchy ([df88f5f](https://github.com/agilecustoms/release/commit/df88f5ff0a0ace6ca5d3ea80658c54df50e33385))
* dev-release S3 path is feature-*, auto-delete in 30 days ([db2c90a](https://github.com/agilecustoms/release/commit/db2c90a031c2c7ee616dbd61b399617b52986af2))
* examples show the latest versions (Java 25, Node 26, Python 3.15, setup-uv 10.4.2) ([3b060d6](https://github.com/agilecustoms/release/commit/3b060d6255fb92eee08c0e3adaf561ef9f31a3c6))
* md reference-style links, grouped at the bottom [skip ci] ([0db6595](https://github.com/agilecustoms/release/commit/0db6595b71859bebcc2cf6a65bb833889c94ca9a))
* md tables within 120 chars [skip ci] ([a050028](https://github.com/agilecustoms/release/commit/a0500285ddaee3f47e21b7a49ceae4f642cbfa21))
* README and AGENTS.md lines within 120 chars, long input descriptions in Details ([88c1d35](https://github.com/agilecustoms/release/commit/88c1d35590af0317ff79343283d567ccf252ef38))
* README structure per repo-standards rule 002, AGENTS.md Tech summary, Context, Development ([8c61551](https://github.com/agilecustoms/release/commit/8c6155198e07aded94de48cefa3e643b17d8227f))
* release procedure in docs/contribution.md, referenced from AGENTS.md ([6ef0abd](https://github.com/agilecustoms/release/commit/6ef0abd813ef718a68dc3817045e3f75108afcfe))
* revert dev-release.md table [skip ci] ([9ad50bb](https://github.com/agilecustoms/release/commit/9ad50bb6bb4d5564e8f1f40da748be3d84ed4031))
* shorter dev-release.md comparison table [skip ci] ([09297d2](https://github.com/agilecustoms/release/commit/09297d24a6cdf27856758bbed27bdf341849465d))
* wrap md lines at 120 chars [skip ci] ([b3c7a84](https://github.com/agilecustoms/release/commit/b3c7a84b382d51b615b63c44782d06b5944a639e))

### Bug Fixes

* aws-ecr false is not treated as true ([7f1be18](https://github.com/agilecustoms/release/commit/7f1be180f1b235a950179994fd4fb0aa86b565c0))

### Miscellaneous

* bump release-gen to v5.0.9, publish-s3 to v2.2.15 ([e46b2a4](https://github.com/agilecustoms/release/commit/e46b2a46468e50e82c1e284e6c798d66887e8436))
* publish-s3 v2.2.15 -> v2.2.16: dev-release does not delete old files ([fc8c5be](https://github.com/agilecustoms/release/commit/fc8c5be946d653a2bf46e0c5cfd449ebf691ae37))
* publish-s3 v2.2.16 -> v2.2.17 (bundled with esbuild), release-gen v5.0.9 -> v5.0.12 (deps within ranges) ([545d090](https://github.com/agilecustoms/release/commit/545d0903390ac5a06f4a07f8b78781f244f38e88))
* release-gen v5.0.3 -> v5.0.8, setup-maven-codeartifact v2.5.0 -> v2.5.7, publish-s3 v2.2.8 -> v2.2.13 ([0fbdeb9](https://github.com/agilecustoms/release/commit/0fbdeb9e5c27d5b9f6d74dda820c8f9142a5452b))
* setup-uv v10.3.3 -> v10.4.0 ([8c10a97](https://github.com/agilecustoms/release/commit/8c10a9711d0039ba7c712f2ec126fc1eff3c8f21))
* update dependencies (release-gen 5.0.14, publish-s3 2.2.18, setup-uv 10.4.2) ([659510e](https://github.com/agilecustoms/release/commit/659510e3f6fbc61b746247e2e1a2533345f4ba4e))


## [6.2.0](https://github.com/agilecustoms/release/compare/v6.1.1...v6.2.0) (2026-11-15)

### Documentation

* env-api example matches the real repo (python3.14 runtime, handler module lambda_handler, ruff instead of pylint) [skip ci] ([8cd663f](https://github.com/agilecustoms/release/commit/8cd663f4f75ba9b3e88f54cc1e4fb933d042d09d))
* fix mismatches with action and real repos (dev-branch-prefix, GH_TOKEN env, prerelease tables, broken links, examples), add AGENTS.md ([98ce602](https://github.com/agilecustoms/release/commit/98ce602602866011355f72936e03bbd8326d2664))
* Google Artifact Registry artifact type (example, Workload Identity Federation, tags, dev-release), test coverage ([603f1e9](https://github.com/agilecustoms/release/commit/603f1e9eaf97f094800fc84b61b9d83af09c6670))
* prerelease channel can change only together with prerelease suffix, roadmap mentions Google Artifact Registry ([541cc2f](https://github.com/agilecustoms/release/commit/541cc2f02eed6ce828ea639456d4d298bd7ab8b8))
* sort inputs alphabetically [skip ci] ([b02a9ac](https://github.com/agilecustoms/release/commit/b02a9ac7d444dacdfb4ea5c7ae5ecb696a267eb1))

### Features

* GCP inputs gcp-project, gcp-region, gcp-artifact-repository, gcp-service-account (short name) instead of full registry and service account email ([f972a7f](https://github.com/agilecustoms/release/commit/f972a7f5bbfc0a2b4400569420276d35c0558e5c))
* publish Docker image to Google Artifact Registry (gcp-artifact-registry, gcp-service-account, gcp-workload-identity-provider) ([be433f3](https://github.com/agilecustoms/release/commit/be433f341db1c605dffa8d7c6c5ddb011f3095ea))

### Miscellaneous

* actions/setup-node v6 -> v7, actions/setup-java v5 -> v6, astral-sh/setup-uv v8.1.0 -> v10.3.3 (also in env-api example) ([176a60c](https://github.com/agilecustoms/release/commit/176a60c83a79fded02b9296558512a24422c0ed4))
* release-gen v5.0.0 -> v5.0.3, publish-s3 v2.2.4 -> v2.2.8 (dependency updates, Node 24 actions) ([36d7f41](https://github.com/agilecustoms/release/commit/36d7f41c122f348b628d3a25b296dda2381d97e2))


## [6.1.1](https://github.com/agilecustoms/release/compare/v6.1.0...v6.1.1) (2026-11-01)

### Miscellaneous

* rename Lint job to Validate, add Test job that aggregates Input-Validation and E2E-* results (required check) [skip ci] ([3666cfa](https://github.com/agilecustoms/release/commit/3666cfa7913a6d1ad8a7d15b1dcdb79ea69ea9dc))
* trigger release ([ca75bb8](https://github.com/agilecustoms/release/commit/ca75bb8fe2b3c0820e3395724678416ef084e3dc))
* trigger release (previous merge had [skip ci]) ([6b89b6f](https://github.com/agilecustoms/release/commit/6b89b6f187c7b5dd2127255e84a6176d553ea1f8))
* use setup-maven-codeartifact v2.5.0 ([6d38b8a](https://github.com/agilecustoms/release/commit/6d38b8ad475075e4cd4f34fccd2cd9b09be49e67))


## [6.1.0](https://github.com/agilecustoms/release/compare/v6.0.0...v6.1.0) (2026-10-23)

### Documentation

* small doc fix ([23858dd](https://github.com/agilecustoms/release/commit/23858ddeb15c0614b4e2e7cf6262eeb8fe9f560d))
* use agilecustoms/release@v6 ([c94d83d](https://github.com/agilecustoms/release/commit/c94d83df73a0fa7b3b59b8db11d0f0df1b0828a7))

### Features

* explain rejected release push when branch changed during release ([73176ef](https://github.com/agilecustoms/release/commit/73176ef0967b8365000de867a4815e180164f594))
* restore build job's maven cache in release job ([4353583](https://github.com/agilecustoms/release/commit/4353583144d480d1fa3f5d0b96dd6ec9d8d0d636))

### Miscellaneous

* stream maven deploy log ([a2169ed](https://github.com/agilecustoms/release/commit/a2169ed7c942ac43eef28eaae575415a425ea873))
* use setup-maven-codeartifact v2.4.0 (working Maven Central URL) ([4d33b48](https://github.com/agilecustoms/release/commit/4d33b487abf625fa0c4733a93357bdac90e2f972))


## [6.0.0](https://github.com/agilecustoms/release/compare/v5.5.0...v6.0.0) (2026-10-14)

### ⚠ BREAKING CHANGES

- output 'version' is bare (was git tag 'v1.2.3', now '1.2.3'), new output 'git-tag' has the git tag
- output 'version-number' is removed, use 'version'
- pre-publish-script: $version is bare, $version_number is replaced by $git_tag
- S3 dirs and Docker tags are bare (were 'v1.2.3', now '1.2.3')
- explicit version input: tag-format is applied to git tags (version '1.2.3' -> git tag 'v1.2.3')

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>

### Documentation

* add v5 -> v6 migration guide ([7668d9b](https://github.com/agilecustoms/release/commit/7668d9ba889eccc86dac2fb7127feabdb96ddb90))
* update cover image ([86a35c9](https://github.com/agilecustoms/release/commit/86a35c9849ba0b275d1b13cbca00176eddbcb708))
* update roadmap ([d788f12](https://github.com/agilecustoms/release/commit/d788f127bd96e90f6b36b440011e52db903d6aed))

### Features

* version is bare semantic version, tag-format applies only to git tags ([1d2d7be](https://github.com/agilecustoms/release/commit/1d2d7be17206011f2241e957462a1b14748b0415))


## [5.5.0](https://github.com/agilecustoms/release/compare/v5.4.0...v5.5.0) (2026-10-11)

### Features

* strip tag-format prefix from version in manifests, add version-number output ([979a755](https://github.com/agilecustoms/release/commit/979a755d38cc8786db8b5ab42c34b69e71068fc0))

### Bug Fixes

* do not execute summary as shell code ([f579407](https://github.com/agilecustoms/release/commit/f579407037413baa97e8bc47274846f2f7157bce))

### Miscellaneous

* add E2E release tests ([8497521](https://github.com/agilecustoms/release/commit/84975213c84cf1c0ad4827540cd668ac88c86957))
* add E2E tests for dev-release, prerelease and uv.lock ([8fb8085](https://github.com/agilecustoms/release/commit/8fb80853b3f0bdc8eb2d654d2370f33d5c4481d2))
* add input validation tests ([6828bcc](https://github.com/agilecustoms/release/commit/6828bcc3c78127fa519b8f0758d2d6509edab704))
* add Release job after all tests, rename workflow to Build ([44454a0](https://github.com/agilecustoms/release/commit/44454a0218bbddd661b63458369d3112cfd571c0))
* add sandbox release test ([1686486](https://github.com/agilecustoms/release/commit/16864865c576d549afbf305fa71b5e2ded948b01))
* keep in test-coverage.md only features not covered by E2E tests ([3d7909e](https://github.com/agilecustoms/release/commit/3d7909e7318568854623e4fbcd380103167c45bc))
* move release commit tests into separate job ([3f03377](https://github.com/agilecustoms/release/commit/3f033777419246c0892cbd247a7b4ab098cf1c93))
* release after all tests pass ([ab69765](https://github.com/agilecustoms/release/commit/ab69765417fc048116c78f6730604d0e74452f7d))
* remove E2E tests duplicating release-gen integration tests ([2e08732](https://github.com/agilecustoms/release/commit/2e087324b930d8d90b6a57cd5d728e7e2d9a1ff7))
* test new files created by pre-publish-script ([5f3dd59](https://github.com/agilecustoms/release/commit/5f3dd59588eb2339a400635499b475db0d2b7161))
* unify .gitignore sections [skip ci] ([a61dc36](https://github.com/agilecustoms/release/commit/a61dc36107990f8071605069b0a49f690247ce48))


## [5.4.0](https://github.com/agilecustoms/release/compare/v5.3.1...v5.4.0) (2026-10-09)

### Documentation

* update GitHub actions versions in examples ([12745e0](https://github.com/agilecustoms/release/commit/12745e08af49ea99367a5a9de70b4f6cc8ed155b))

### Features

* never force-push the release branch, force only tags and notes ([7b4e29a](https://github.com/agilecustoms/release/commit/7b4e29a2bdb38fe682c1979ded338b417d8bb0c9))

### Miscellaneous

* update GitHub actions to latest versions ([2abab18](https://github.com/agilecustoms/release/commit/2abab18d1a7301ff5bf20e07f3d3edd3c89ec7df))
* use latest release-gen and publish-s3 ([586544f](https://github.com/agilecustoms/release/commit/586544f412a5e393efec03e5e4c4625e2b245027))


## [5.3.1](https://github.com/agilecustoms/release/compare/v5.3.0...v5.3.1) (2026-05-31)

### Documentation

* update supported artifact types ([3942065](https://github.com/agilecustoms/release/commit/394206503686f154f885261f996f0c144e331363))


## [5.3.0](https://github.com/agilecustoms/release/compare/v5.2.3...v5.3.0) (2026-05-30)

### Features

* support uv (python package manager) ([c27f68b](https://github.com/agilecustoms/release/commit/c27f68b67bd7dd5fedb4ab775789d0f64598c03d))


## [5.2.3](https://github.com/agilecustoms/release/compare/v5.2.2...v5.2.3) (2026-05-29)

### Miscellaneous

* update dependencies ([597c1c1](https://github.com/agilecustoms/release/commit/597c1c109c080eb532211177135af1c464f9d7f6))


## [5.2.2](https://github.com/agilecustoms/release/compare/v5.2.1...v5.2.2) (2026-05-14)

### Bug Fixes

* maven deploy error handling ([4b2c714](https://github.com/agilecustoms/release/commit/4b2c714fe543303e8c65186813f055ebc45501c6))

### Miscellaneous

* more consistent work with git tags ([7fd7f45](https://github.com/agilecustoms/release/commit/7fd7f459764498451812356f635bdde97f85db32))
* pass aws-region as parameter in publish-s3, previously it was inferred from env variables set by login aws action ([b31b5ba](https://github.com/agilecustoms/release/commit/b31b5ba0fdd6a4f251174a197230ae80fec1a929))
* reorder inputs in alphabetic order ([1412a98](https://github.com/agilecustoms/release/commit/1412a989b8fd89e0106f3544d1303780a9a5bb11))
* set aws-codeartifact-repository default to maven ([2466872](https://github.com/agilecustoms/release/commit/2466872dcea203765a413a6a73d10e8ce21a8dc4))
* use latest release-gen ([3947cad](https://github.com/agilecustoms/release/commit/3947cad08f84d9bfbb7d754fb79023883486ffc8))
* use pip install instead of pipx install. that should make poetry installation ~5 seconds faster ([133a2ca](https://github.com/agilecustoms/release/commit/133a2ca92deffa5863bf89c26415e567dd717caa))
* use setup-maven-codeartifact which checks that repository is not empty ([d8a3adf](https://github.com/agilecustoms/release/commit/d8a3adf9d72dee8fea023b8e3933c7fd9181f7b7))


## [5.2.1](https://github.com/agilecustoms/release/compare/v5.2.0...v5.2.1) (2026-04-05)

### Miscellaneous

* upgrade internal actions to use TypeScript 6 ([dbc00f3](https://github.com/agilecustoms/release/commit/dbc00f314c9925d15abf179744b807314e24d015))


## [5.2.0](https://github.com/agilecustoms/release/compare/v5.1.1...v5.2.0) (2026-03-17)

### Features

* upgrade dependencies to support Node 24 ([5aa6621](https://github.com/agilecustoms/release/commit/5aa6621c97998e8c244c14afd4b8869fa9637621))


## [5.1.1](https://github.com/agilecustoms/release/compare/v5.1.0...v5.1.1) (2026-02-12)

### Documentation

* improve documentation regarding ECR dev-release ([b6e712e](https://github.com/agilecustoms/release/commit/b6e712e87ae89d119a515996fb1d9f58e3605104))


## [5.1.0](https://github.com/agilecustoms/release/compare/v5.0.0...v5.1.0) (2026-02-09)

### Features

* remove node-version input ([#35](https://github.com/agilecustoms/release/issues/35)) ([a4bf7cc](https://github.com/agilecustoms/release/commit/a4bf7cc9aa90a27b05639aa6636b10269ec9118b))


## [5.0.0](https://github.com/agilecustoms/release/compare/v4.0.0...v5.0.0) (2026-02-09)

### ⚠ BREAKING CHANGES

* introduce input npm-publish instead of env variable NPM_TOKEN

### Features

* use OIDC for NPM authorization ([b65598e](https://github.com/agilecustoms/release/commit/b65598e8eeb6997db1d6918f6b2b98cd26b8d872)), closes [#34](https://github.com/agilecustoms/release/issues/34)


## [4.0.0](https://github.com/agilecustoms/release/compare/v3.1.1...v4.0.0) (2026-02-01)

### ⚠ BREAKING CHANGES

* "conventionalcommits" is the only supported preset now. input `npm-extra-deps` is eliminated. See Migration Guide

### Features

* get rid of npm-extra-deps ([69e995e](https://github.com/agilecustoms/release/commit/69e995e0fb3e990f172357da3547d5a9b635708b))

### Documentation

* add migration guide ([0a12636](https://github.com/agilecustoms/release/commit/0a12636969e41b125f368e31d88b4cbd9212ee9b))
* fix documentation to reflect conventional commits usage ([3da0c53](https://github.com/agilecustoms/release/commit/3da0c534c86fe7a36b0cae24eee1097871d3d755))
* move ecosystem chapter lower in README.md ([ff803ac](https://github.com/agilecustoms/release/commit/ff803acf246298b7ae07dbf3e87e92aa6cc33393))
* replace v3 with v4 in documentation ([cf33de7](https://github.com/agilecustoms/release/commit/cf33de7dcd48632e7fb21b454c39bcbd25f298c4))
* update test coverage ([a1f63b4](https://github.com/agilecustoms/release/commit/a1f63b41c4f5a1e51b5ac3f6e690e8cd3a43c975))

### Miscellaneous

* update release-gen and publish-s3 patch versions ([47d22ad](https://github.com/agilecustoms/release/commit/47d22add4d9cb74bd39bbbad57f5134dae464b94))
* use latest minor version for aws-actions/configure-aws-credentials ([fb7f898](https://github.com/agilecustoms/release/commit/fb7f89808ad7a3541acb95b3d46cff686e465112))


## [3.1.1](https://github.com/agilecustoms/release/compare/v3.1.0...v3.1.1) (2026-01-30)

### Documentation

* add another competitor action in Acknowledgement list ([3f07784](https://github.com/agilecustoms/release/commit/3f07784c4831468403710bec63a6b15e072e4c03))

### Miscellaneous

* use release-gen version that doesn't print extra messages during npm install ([69d9950](https://github.com/agilecustoms/release/commit/69d9950e73144d32cfa0d07c4d2a370c66f3e901))


## [3.1.0](https://github.com/agilecustoms/release/compare/v3.0.1...v3.1.0) (2026-01-20)

### Features

* support actions/checkout@v6 ([#31](https://github.com/agilecustoms/release/issues/31)) ([41bdce1](https://github.com/agilecustoms/release/commit/41bdce1e31ae8a1e6d5bcdf6660a17a2f744d42b))


## [3.0.1](https://github.com/agilecustoms/release/compare/v3.0.0...v3.0.1) (2026-01-14)

### Documentation

* remove duplicate link ([c8f115b](https://github.com/agilecustoms/release/commit/c8f115bf34fd8de43cfe78989f86bd1426806c8e))


## [3.0.0](https://github.com/agilecustoms/release/compare/v2.1.0...v3.0.0) (2025-12-31)

### ⚠ BREAKING CHANGES

* change input 'aws-codeartifact-maven' semantics

### Features

* change input 'aws-codeartifact-maven' semantics ([faff998](https://github.com/agilecustoms/release/commit/faff9981d6eed8b1fc50aa1972dbd4a18f159871))
* support mvnw ([234fb46](https://github.com/agilecustoms/release/commit/234fb46763e4f3f2fe9a48407f54b4108e98e2ad))
* update-version-in-manifest ([cd2a9fb](https://github.com/agilecustoms/release/commit/cd2a9fba5fba3b55298ad734b4ca72d31e5e6bca))

### Bug Fixes

* use version of 'setup-maven-codeartifact' with fixed aws-login logic ([589567c](https://github.com/agilecustoms/release/commit/589567c3b65197575be473349e0b97b8f4b448dc))

### Documentation

* use actions/cache@v5 in examples ([255e75e](https://github.com/agilecustoms/release/commit/255e75e8c205150c12bb9fd4ff575ef781bc968c))

### Miscellaneous

* bump publish-s3 version (update deps) ([1bed3a5](https://github.com/agilecustoms/release/commit/1bed3a5c9181453dca9bef348d95daaa3e6d5573))
* remove 'set +e' bcz it is default behavior ([3b455ad](https://github.com/agilecustoms/release/commit/3b455ade5cdf02347f3621db05ffb24e3a133608))
* update dependencies ([4075d68](https://github.com/agilecustoms/release/commit/4075d686bf125cdb1f91f97844e358b355c45952))
* use latest setup-maven-codeartifact with removed 'mvn -v' command ([f6621d8](https://github.com/agilecustoms/release/commit/f6621d87fd04ad0c277646c956e6d20ee00e58ca))
* use most recent setup-maven-codeartifact with improved logging ([f0cde60](https://github.com/agilecustoms/release/commit/f0cde60889c59f161ba80ec808f3350667e43939))
* use ubuntu-slim ([703a47d](https://github.com/agilecustoms/release/commit/703a47d863151fb5ae6b09aaabb53b531ce28434))


## [2.1.0](https://github.com/agilecustoms/release/compare/v2.0.2...v2.1.0) (2025-11-04)

### Features

* switch to node 24 before calling release-gen action (because now some of its dependencies require node 24) ([ec609df](https://github.com/agilecustoms/release/commit/ec609dfb3b9d5cbcd6f472dc6c247cf23bc30295))

### Documentation

* add a link to the new Terraform module to provision security-aware GH repos ([5874372](https://github.com/agilecustoms/release/commit/587437203fde13314d216b875361078264ea5894))
* update documentation, mainly to cover best practices of using one workflow with two jobs (Build and Release) and two workflows: Build and Release ([eec2a87](https://github.com/agilecustoms/release/commit/eec2a875dbef7c1d453c9d7717e602474c8f834e))

### Miscellaneous

* update dependencies ([a140477](https://github.com/agilecustoms/release/commit/a140477aaae6fdaddc7f3c53cc1ab07a13713d87))
* use release-gen@v3.1.0 which now require Node 24 (release action itself requires node 24 from v2) ([d2f8f13](https://github.com/agilecustoms/release/commit/d2f8f139cef20e27d6b4b6ecd0e1117f63212e14))


## [2.0.2](https://github.com/agilecustoms/release/compare/v2.0.1...v2.0.2) (2025-11-04)

### Miscellaneous

* pin dependencies minor versions ([80fb518](https://github.com/agilecustoms/release/commit/80fb5188996d525fe7ff169ff4ae166273b14d77))


## [2.0.1](https://github.com/agilecustoms/release/compare/v2.0.0...v2.0.1) (2025-09-30)

### Documentation

* add link to terraform module to create release-ready github repos ([d75d4b8](https://github.com/agilecustoms/release/commit/d75d4b81d41cea8bc930a91743a75f6ed1a82153))


## [2.0.0](https://github.com/agilecustoms/release/compare/v1.2.0...v2.0.0) (2025-09-21)

### ⚠ BREAKING CHANGES

* upgrade actions to versions using Node24

### Features

* upgrade actions to versions using Node24 ([9ac1d28](https://github.com/agilecustoms/release/commit/9ac1d280b551b0af04b5152415f71a25c5baa186))


## [1.2.0](https://github.com/agilecustoms/release/compare/v1.1.3...v1.2.0) (2025-09-21)

### Features

* add python-version input ([76f9a6f](https://github.com/agilecustoms/release/commit/76f9a6f8f726a285dacbf6316cd3324dc5b38d27))

### Documentation

* fix description [skip ci] ([d682583](https://github.com/agilecustoms/release/commit/d68258391328429521d37c65d9087c7efcc8d269))

### Miscellaneous

* update configure-aws-credentials to v5 ([8cb4076](https://github.com/agilecustoms/release/commit/8cb4076be2ff873aeacf553ced08b7cedc194a9e))


## [1.1.3](https://github.com/agilecustoms/release/compare/v1.1.2...v1.1.3) (2025-09-21)

### Documentation

* update documentation for new github actions checkout and download-artifact ([2e92732](https://github.com/agilecustoms/release/commit/2e9273277efd02ed6d48f900991160464c7fa20d))


## [1.1.2](https://github.com/agilecustoms/release/compare/v1.1.1...v1.1.2) (2025-09-06)

### Documentation

* dev-release risk analysis ([919c275](https://github.com/agilecustoms/release/commit/919c2751ddedbb22e86859b6a8c8dae9578a8355))


## [1.1.1](https://github.com/agilecustoms/release/compare/v1.1.0...v1.1.1) (2025-09-01)

### Miscellaneous

* update description for Marketplace (must be less than 125 characters) ([d0b781e](https://github.com/agilecustoms/release/commit/d0b781e6f4cf1a0b8f332faebf4b3626b68484e5))


## [1.1.0](https://github.com/agilecustoms/release/compare/v1.0.2...v1.1.0) (2025-09-01)

### Features

* default value for 'aws-codeartifact-repository' input ([2bdf70d](https://github.com/agilecustoms/release/commit/2bdf70d96ad85b3dee9d0ba66800abd7dd5eb140))

### Documentation

* add example of company-specific GH action wrapper ([41d35b4](https://github.com/agilecustoms/release/commit/41d35b4793769ae9cb3e9c91762b4ab2e6c85834))
* add example of releasing static web site ([df7b247](https://github.com/agilecustoms/release/commit/df7b2471f02ed989632c4bd3c721352ddba26b00))
* document dev-release security ([c9167e3](https://github.com/agilecustoms/release/commit/c9167e34a33237b837ca0db874e3721554be8dee))
* review with AI-1 [skip ci] ([20210de](https://github.com/agilecustoms/release/commit/20210de9287281be9a7cba8f7b0969cd46e85485))
* review with AI-2 [skip ci] ([d379a14](https://github.com/agilecustoms/release/commit/d379a14300f7a128e62018051129c76fd9da4ec8))
* review with AI-3 [skip ci] ([cb3896a](https://github.com/agilecustoms/release/commit/cb3896ae1981d9dd90dc063ad6694d126cbfb343))
* review with AI-4 [skip ci] ([fb7de40](https://github.com/agilecustoms/release/commit/fb7de407cf5079f4564250999f63cf3df30632d0))
* review with AI-5 [skip ci] ([cad4f67](https://github.com/agilecustoms/release/commit/cad4f672328ba1983c828f3da2054eaf1610021d))
* review with AI-6 [skip ci] ([32f2f50](https://github.com/agilecustoms/release/commit/32f2f5079044cdbbbb9748345fb738ab42594859))
* review with AI-7 [skip ci] ([9d404f0](https://github.com/agilecustoms/release/commit/9d404f03ce46f5c94ee26824ace829f3e3f3e053))

### Miscellaneous

* update description for Marketplace ([574f27f](https://github.com/agilecustoms/release/commit/574f27f39b028dab76c8cfd9df95d448bd8a0ba4))


## [1.0.2](https://github.com/agilecustoms/release/compare/v1.0.1...v1.0.2) (2025-08-24)

### Documentation

* update name to publish in GH marketplace ([eb7dfa6](https://github.com/agilecustoms/release/commit/eb7dfa6f5ffc067b1f54db03994476299feb2d81))


## [1.0.1](https://github.com/agilecustoms/release/compare/v1.0.0...v1.0.1) (2025-08-24)

### Documentation

* change status from beta to released ([902f5d3](https://github.com/agilecustoms/release/commit/902f5d39d4d88ea277d4b95764d44b31e78ec7e6))


## [1.0.0](https://github.com/agilecustoms/release/compare/v0.17.1...v1.0.0) (2025-08-24)

### Features

* add java-version input - pass it into setup-maven-codeartifact action ([e707ff4](https://github.com/agilecustoms/release/commit/e707ff4254776e8a6694e1021713b3122a7d2a5c))
* by default do not push git changes in dev-release mode ([2ef866e](https://github.com/agilecustoms/release/commit/2ef866e08fdc0a538e783813388988a9573a7664))
* channel supports ${name} placeholder ([94405f0](https://github.com/agilecustoms/release/commit/94405f0a4c698f4fd16a53542e86a0d96a4bcb96))
* explicit version mode now supports floating tags and release channel ([4379996](https://github.com/agilecustoms/release/commit/4379996531c9cd47e0236ab752400fb23bb21e75))
* first beta ([b8a248f](https://github.com/agilecustoms/release/commit/b8a248fe5ca36ca0efd8629e6476ebbd82802e8c))
* remove 'git push' in dev-release mode ([3944b22](https://github.com/agilecustoms/release/commit/3944b223d934f1a17137f1e676602227fb2c38a8))
* rename NPM_PUBLIC_TOKEN to be just NPM_TOKEN, add parameter 'npm-visibility' to support private packages ([19ca27a](https://github.com/agilecustoms/release/commit/19ca27a5be1941f45f628203f0e72f4aff9aaa24))
* use new release-gen with cleaner error messages ([a7f9593](https://github.com/agilecustoms/release/commit/a7f95930dc23066982c6d7a901688aef3f86161a))

### Bug Fixes

* change dev-release == false to be dev-release != true ([b6abc49](https://github.com/agilecustoms/release/commit/b6abc49b373c43f751899f50670f585c2ea2d74c))
* do not attempt to delete old tags in dev-release mode ([d7c033c](https://github.com/agilecustoms/release/commit/d7c033ce4e241fc4c103778778524e3ea21f244c))
* do not update version in package.json in dev-release mode ([9fb3c8d](https://github.com/agilecustoms/release/commit/9fb3c8d5125960c5c8a6b588b1d9ff35b39a1e5b))
* do not update version in pyproject.toml if dev-release = true ([e1cd095](https://github.com/agilecustoms/release/commit/e1cd095ac64d5feca58f60d18520d46f06711a9a))
* git push dev-release only if there are changes ([09b058a](https://github.com/agilecustoms/release/commit/09b058aad535c493190e159e76b8395295f388be))
* run 'git config' right before commit ([0f6cf54](https://github.com/agilecustoms/release/commit/0f6cf54220533a397bc0b21c0603dc3cf36c71f4))
* use publish-s3v1.0.1 with graceful handling of dev-release input ([6617ea5](https://github.com/agilecustoms/release/commit/6617ea5d7eccbc6514dc2750d8bc930ed45c856f))

### Documentation

* configuration.md ([f1bebe4](https://github.com/agilecustoms/release/commit/f1bebe4f03a1bd7f49c15a307eeda91df6a60b5d))
* cover entire lifecycle of a prerelease branch ([a99df7f](https://github.com/agilecustoms/release/commit/a99df7fdf242be4d63d3f49af56f07580c43f0e3))
* document artifact types, provide examples, update authorization documentation ([af6e516](https://github.com/agilecustoms/release/commit/af6e516cee8c1ebc736aeed6bd27b6fe50bc1557))
* document security risks with dev-release mode and remediation ([200e162](https://github.com/agilecustoms/release/commit/200e162eba643ddca3c7da59df6d6db3b06ea6b0))
* fix release channel support for 'version-bump' ([d7e5f97](https://github.com/agilecustoms/release/commit/d7e5f9768155b4a7ffe82fa5b82a36164581d0d0))
* testing document and troubleshooting updates ([ff68632](https://github.com/agilecustoms/release/commit/ff686327d3ebacebdf195dde82b2ba6ad23fbb7f))
* update cover image, add npmjs ([ecfc8c8](https://github.com/agilecustoms/release/commit/ecfc8c8788ac27a6b12d6d892a520305ba6cb61a))
* update feature coverage for "version bump" mode ([4512b8c](https://github.com/agilecustoms/release/commit/4512b8c158f30246fe2c90d6170fb661cf2ce83e))

### Miscellaneous

* bump downstream dependencies version - just maintenance updates ([1c3e794](https://github.com/agilecustoms/release/commit/1c3e7947309a6be7e3b5d24092c1c10659c2d739))
* do not print summary in dev-release mode ([3a50957](https://github.com/agilecustoms/release/commit/3a5095776b1334ae4b1679d9ef829feaef49ae5f))
* log changed files before git push in dev-release mode ([4f4470c](https://github.com/agilecustoms/release/commit/4f4470c1544e5ee3706a54cdc4b7714c29fceb11))
* log changed/added files before commit ([ee50494](https://github.com/agilecustoms/release/commit/ee504945052c2f0967301bcd13c36a00e7e906a0))
* pin publish-s3 to v1.0.0 ([ca6cd84](https://github.com/agilecustoms/release/commit/ca6cd8460a59b1035c073a1f1acb54b0eb0cb898))
* pin setup-maven-codeartifact version ([883ff12](https://github.com/agilecustoms/release/commit/883ff121b407558f7eab3211d09c4b37db3215f9))
* update configure-aws-credentials ([6206344](https://github.com/agilecustoms/release/commit/62063445cccceb682d4d9d790273959e7892b958))
* use token from release env ([9c7ccb6](https://github.com/agilecustoms/release/commit/9c7ccb6a426e51024bea4520f4a6cb6a9201e083))


## [1.0.0-rc.6](https://github.com/agilecustoms/release/compare/v1.0.0-rc.5...v1.0.0-rc.6) (2025-08-24)

### Miscellaneous

* pin publish-s3 to specific version ([6e8800d](https://github.com/agilecustoms/release/commit/6e8800d4280e98d2fcb6d39d36396c395dd00f61))


## [0.17.1](https://github.com/agilecustoms/release/compare/v0.17.0...v0.17.1) (2025-08-12)

### Miscellaneous

* pin publish-s3 to specific version ([6e8800d](https://github.com/agilecustoms/release/commit/6e8800d4280e98d2fcb6d39d36396c395dd00f61))


## [0.17.0](https://github.com/agilecustoms/release/compare/v0.16.0...v0.17.0) (2025-08-10)

### Features

* change dev-branch-prefix default to be 'feature/' ([54c78e5](https://github.com/agilecustoms/release/commit/54c78e58b21ee91c35f33c37ac8f3e0df9fd6286))

### Bug Fixes

* update step names ([9bfbd0f](https://github.com/agilecustoms/release/commit/9bfbd0f20303056290038808d4d997a3e2fc003c))

### Documentation

* (mainly) semantic-commits update ([8d9861a](https://github.com/agilecustoms/release/commit/8d9861a8a93c3db4da16d4de2746507ad7ddb014))
* GH authorization ([c2118e6](https://github.com/agilecustoms/release/commit/c2118e6fef519cfb4f21a5788534bb09c853f6d1))
* improve semantic-commits.md ([dcd6786](https://github.com/agilecustoms/release/commit/dcd67863ff58acdecd30b743d5f52a97c014505f))
* major doc update before release ([2be24db](https://github.com/agilecustoms/release/commit/2be24db0f857c5150b81c3b8c61837a13bec6bed))
* update aws and gh authorization ([b4a8605](https://github.com/agilecustoms/release/commit/b4a8605ca5ac74f3bbf4b1639e85b42f130bf526))


## [0.16.0](https://github.com/agilecustoms/release/compare/v0.15.0...v0.16.0) (2025-08-06)

### Features

* parameter version-bump ([7c821ff](https://github.com/agilecustoms/release/commit/7c821ff20c6e9792e44ff8e0e3aa55150d461509))

### Documentation

* cover different version generation options ([5679408](https://github.com/agilecustoms/release/commit/56794080c1078b1af2e3c8dc25e581cb96bc2c90))
* fix all links ([606782a](https://github.com/agilecustoms/release/commit/606782a84b99f3cf9696a88340be833534cab625))
* great refactoring - distribute all documentation by feature and by artifact type ([0642754](https://github.com/agilecustoms/release/commit/0642754dfc6fd08677de659c87f235964d657742))
* review README.md, rename semantic-release doc ([b71e190](https://github.com/agilecustoms/release/commit/b71e1908e09bb3a1e873f27575aa16140a3436d4))


## [0.15.0](https://github.com/agilecustoms/release/compare/v0.14.0...v0.15.0) (2025-08-03)

### Features

* default-minor ([#17](https://github.com/agilecustoms/release/issues/17)) ([60382cf](https://github.com/agilecustoms/release/commit/60382cf3bac291793b002da877b10841694b6929))


## [0.14.0](https://github.com/agilecustoms/release/compare/v0.13.0...v0.14.0) (2025-08-02)

### Features

* npm release channel ([#16](https://github.com/agilecustoms/release/issues/16)) ([8dd45ea](https://github.com/agilecustoms/release/commit/8dd45ea9153f293871eb6aeb7cb54c1043353ccf))


## [0.13.0](https://github.com/agilecustoms/release/compare/v0.12.1...v0.13.0) (2025-08-02)

### Features

* floating-tags and prereleases ([#15](https://github.com/agilecustoms/release/issues/15)) ([8e1361a](https://github.com/agilecustoms/release/commit/8e1361a7c7159fa7b7f5320e5c51432cef37dc8d))


## [0.12.1](https://github.com/agilecustoms/release/compare/v0.12.0...v0.12.1) (2025-07-30)

### Miscellaneous

* add diagnostic headers to all bash steps ([#14](https://github.com/agilecustoms/release/issues/14)) ([51265b2](https://github.com/agilecustoms/release/commit/51265b2ed2995a634624b2a5ba95ca7be6efdb24))


## [0.12.0](https://github.com/agilecustoms/release/compare/v0.11.0...v0.12.0) (2025-07-30)

### Features

* use release_gen git_tags ([211bb64](https://github.com/agilecustoms/release/commit/211bb6498e3a7dd546e446dac277e7c55362ed26))

### Documentation

* update roadmap and contribution ([7de38b1](https://github.com/agilecustoms/release/commit/7de38b14cfdeac0b7c2e87f8caffecbfe6c837c4))


## [0.11.0](https://github.com/agilecustoms/release/compare/v0.10.1...v0.11.0) (2025-07-29)

### Features

* gracefully handle prerelease ([#12](https://github.com/agilecustoms/release/issues/12)) ([c31f7f7](https://github.com/agilecustoms/release/commit/c31f7f76deb82634e91a98333d1d17986f90aa1f))


## [0.10.1](https://github.com/agilecustoms/release/compare/v0.10.0...v0.10.1) (2025-07-28)

### Bug Fixes

* release-gen return new version as git_tag ([b631c23](https://github.com/agilecustoms/release/commit/b631c231f453aad612f8f9033e96b24fb7284b07))


## [0.10.0](https://github.com/agilecustoms/release/compare/v0.9.0...v0.10.0) (2025-07-27)

### Features

* document maintenance releases ([d208b8c](https://github.com/agilecustoms/release/commit/d208b8c1c50336f08a0b035f6b2231f9ad640602))


## [0.9.0](https://github.com/agilecustoms/release/compare/v0.8.1...v0.9.0) (2025-07-27)

### Features

* validate event trigger ([537bd68](https://github.com/agilecustoms/release/commit/537bd6861dd0b28225fe4c6e28078d712502f097))

### Bug Fixes

* shell script syntax ([2dd34ed](https://github.com/agilecustoms/release/commit/2dd34edd6e5119c178edf182fee92e72b6334d52))
* validate a combination of NPM_PUBLIC_TOKEN and dev-release ([f0e81cd](https://github.com/agilecustoms/release/commit/f0e81cd2d3880a1c4b3d7bfcc8fabf49d72d3763))

### Documentation

* philosophy, roadmap ([05d0ba8](https://github.com/agilecustoms/release/commit/05d0ba883f5c779d72e508c3d32d8ced2eaf4c88))
* update doc to reflect that this action does not support pull_request as trigger ([b958a80](https://github.com/agilecustoms/release/commit/b958a8022e87bcc7ee29fd7d71fb915d4d211ac1))

### Miscellaneous

* add branding ([66efee0](https://github.com/agilecustoms/release/commit/66efee0e999563f82cae4052cb1ca317c0f013fb))


## [0.8.1](https://github.com/agilecustoms/release/compare/v0.8.0...v0.8.1) (2025-07-26)

### Documentation

* add known issues ([716db57](https://github.com/agilecustoms/release/commit/716db57ff660b61b9c37cf899803f98c27db1291))
* add note that action is under development ([a5059d5](https://github.com/agilecustoms/release/commit/a5059d5c5c71c4721fb036fdb881c555f1652fac))
* minor updates ([caabd65](https://github.com/agilecustoms/release/commit/caabd65eb6f343993afc5cf5bf59e73ad0ad3add))
* swap Outputs and Env variables ([6becac2](https://github.com/agilecustoms/release/commit/6becac2ca2f14e75188289bcd1d5ae81185513c8))


## [0.8.0](https://github.com/agilecustoms/release/compare/v0.7.1...v0.8.0) (2025-07-25)

### Features

* rename agilecustoms/publish in agilecustoms/release ([64e77c0](https://github.com/agilecustoms/release/commit/64e77c022591fb7b537caf24f9c90ed379cc0147))


## [0.7.1](https://github.com/agilecustoms/release/compare/v0.7.0...v0.7.1) (2025-07-25)

### Documentation

* update documentation about pyproject.toml ([6cdc4f3](https://github.com/agilecustoms/release/commit/6cdc4f3d8602fc796f04f7050f77f6a2a0e9696e))


## [0.7.0](https://github.com/agilecustoms/release/compare/v0.6.0...v0.7.0) (2025-07-25)

### Features

* update version in pyproject.toml ([#7](https://github.com/agilecustoms/release/issues/7)) ([967fa73](https://github.com/agilecustoms/release/commit/967fa737346cb9c17e7b617cf437c446ebbdca85))


## [0.6.0](https://github.com/agilecustoms/release/compare/v0.5.0...v0.6.0) (2025-07-25)

### Features

* update version in pom.xml even if project doesn't need to be published ([834ee35](https://github.com/agilecustoms/release/commit/834ee35e59cce6971563c78ab6ae01dc8ecb8aec))


## [0.5.0](https://github.com/agilecustoms/release/compare/v0.4.5...v0.5.0) (2025-07-25)

### Features

* update package.json version even if package is NOT published in npm ([9f86465](https://github.com/agilecustoms/release/commit/9f864653528b26616ccd0bab724e94c5929eb1e4))


## [0.4.5](https://github.com/agilecustoms/release/compare/v0.4.4...v0.4.5) (2025-07-25)

### Documentation

* update inputs table ([5272d1a](https://github.com/agilecustoms/release/commit/5272d1a7ce4fbce6d785e0698d0757f647a70e79))


## [0.4.4](https://github.com/agilecustoms/release/compare/v0.4.3...v0.4.4) (2025-07-24)

### Miscellaneous

* add custom .releaserc.json for more granular release notes ([ca9325e](https://github.com/agilecustoms/release/commit/ca9325e21b3672f51283aded8bc8a3f475976f01))


## [0.4.3](https://github.com/agilecustoms/release/compare/v0.4.2...v0.4.3) (2025-07-23)

### Bug Fixes

* improve semantic-release documentation 2 ([0986c70](https://github.com/agilecustoms/release/commit/0986c70fc12bb57f0f253707ba4dc8b6afb17539))


## [0.4.2](https://github.com/agilecustoms/release/compare/v0.4.1...v0.4.2) (2025-07-23)

### Bug Fixes

* improve semantic-release documentation ([ada956b](https://github.com/agilecustoms/release/commit/ada956bba7b11dc2ea4d75cc858cfe4de3fca528))


## [0.4.1](https://github.com/agilecustoms/release/compare/v0.4.0...v0.4.1) (2025-07-23)

### Bug Fixes

* update semantic-release documentation with most robust configuration ([6739fef](https://github.com/agilecustoms/release/commit/6739fef7c0c9aa11338752623de0587c6e33733f))


# [0.4.0](https://github.com/agilecustoms/release/compare/v0.3.0...v0.4.0) (2025-07-21)

### Features

* rename $new_version into just $version ([1d1f22d](https://github.com/agilecustoms/release/commit/1d1f22d3b0173f983a9fc87fd9aec8ef5ae02b38))


# [0.3.0](https://github.com/agilecustoms/release/compare/v0.2.0...v0.3.0) (2025-07-19)

### Features

* print summary ([3151a26](https://github.com/agilecustoms/release/commit/3151a265d369923bffb01df5b1fac8ae7163f3a4))


# [0.2.0](https://github.com/agilecustoms/release/compare/v0.1.0...v0.2.0) (2025-07-19)

### Features

* remove tag-format default value. now default value comes from code, not from input. so you can redefine it in .releaserc.json ([c5acb21](https://github.com/agilecustoms/release/commit/c5acb21dfb8de24ba0e921d0a5f06509be12c19e))


# [1.4.0](https://github.com/agilecustoms/release/compare/v1.3.4...v1.4.0) (2025-07-17)

### Features

* GH_TOKEN env variable is not required any more, bcz it can be configured at checkout action ([a4d35b3](https://github.com/agilecustoms/release/commit/a4d35b39a743aec43f7f1f50ff107eaa23f26b46))
* rename input ([a72da06](https://github.com/agilecustoms/release/commit/a72da06ce946e5c786812097537f8ab588cd068e))


## [1.3.4](https://github.com/agilecustoms/release/compare/v1.3.3...v1.3.4) (2025-07-17)

### Bug Fixes

* move Git configure in front of semantic-release ([ec738e4](https://github.com/agilecustoms/release/commit/ec738e4a046a0e52c8aa4c02b8375db5dddd3f31))


## [1.3.3](https://github.com/agilecustoms/release/compare/v1.3.2...v1.3.3) (2025-07-16)

### Bug Fixes

* remove extra debug ([c0b500a](https://github.com/agilecustoms/release/commit/c0b500a3f46a8558c18afa1173d194a0627ee46a))


## [1.3.2](https://github.com/agilecustoms/release/compare/v1.3.1...v1.3.2) (2025-07-16)

### Bug Fixes

* remove debugging, add reference .git/config file (token is revoked) ([25af0a5](https://github.com/agilecustoms/release/commit/25af0a56f46cc5c1505962a924a499d7b33fde80))


## [1.3.1](https://github.com/agilecustoms/release/compare/v1.3.0...v1.3.1) (2025-07-16)

### Bug Fixes

* base64 encode the token ([fceb06e](https://github.com/agilecustoms/release/commit/fceb06e575b1fae43257854cccd32ca9f756226b))
* do not wrap line when generate base64 string ([6250798](https://github.com/agilecustoms/release/commit/62507983383ec8ae995ca822513297211142fcb4))
* instead of ([6f0bdc0](https://github.com/agilecustoms/release/commit/6f0bdc0d94f169fac89f0804ef43180baf887310))


# [1.3.0](https://github.com/agilecustoms/release/compare/v1.2.0...v1.3.0) (2025-07-15)

### Features

* add support of release-plugins ([16fb320](https://github.com/agilecustoms/release/commit/16fb320407f3eaa679e76dd658a20db523f01ffb))


# [1.2.0](https://github.com/agilecustoms/release/compare/v1.1.2...v1.2.0) (2025-07-14)

### Features

* use updated release_gen with new features ([bb1abd6](https://github.com/agilecustoms/release/commit/bb1abd6737fd52f5c6aa56fecc5aa2249b295478))


## [1.1.2](https://github.com/agilecustoms/release/compare/v1.1.1...v1.1.2) (2025-07-11)

### Bug Fixes

* remove debug step ([b7429f3](https://github.com/agilecustoms/release/commit/b7429f3b3bf7e1c4582417493183d38090f7aa3e))


## [1.1.1](https://github.com/agilecustoms/release/compare/v1.1.0...v1.1.1) (2025-07-10)


# [1.1.0](https://github.com/agilecustoms/release/compare/v1.0.0...v1.1.0) (2025-07-09)

### Features

* support git commit and push for dev-release ([96a8c72](https://github.com/agilecustoms/release/commit/96a8c720cf7f02a7cd057b999c232f2222216f8a))


# [1.0.0](https://github.com/agilecustoms/release/compare/v0.15.2...v1.0.0) (2025-07-08)

### Features

* try major release ([f028002](https://github.com/agilecustoms/release/commit/f028002f2b3579f6875e21c78030135f0a710890))


### BREAKING CHANGES

* try major release


## [0.15.2](https://github.com/agilecustoms/release/compare/v0.15.1...v0.15.2) (2025-07-08)

### Performance Improvements

* test ([ce95e55](https://github.com/agilecustoms/release/commit/ce95e55d5cbd45cf242d9803b7bc869827010d0b))


## [0.15.1](https://github.com/agilecustoms/release/compare/v0.15.0...v0.15.1) (2025-07-08)

### Bug Fixes

* test ([082d8d4](https://github.com/agilecustoms/release/commit/082d8d435ecd583632308f33ec4ffff6979c8c90))


# [0.15.0](https://github.com/agilecustoms/release/compare/v0.14.7...v0.15.0) (2025-07-06)


### Features

* switch back to default changelog title ([2518a55](https://github.com/agilecustoms/release/commit/2518a55e2da2838ce184ffc47ad2329c60233c58))



## [0.14.7](https://github.com/agilecustoms/release/compare/v0.14.6...v0.14.7) (2025-07-06)


### Bug Fixes

* try non default changelog ([dfb3c44](https://github.com/agilecustoms/release/commit/dfb3c44ab9219dabebe3640af71bee3ee3c53828))



## [0.14.6](https://github.com/agilecustoms/release/compare/v0.14.5...v0.14.6) (2025-07-06)


### Bug Fixes

* try just # Changelog ([cb8427a](https://github.com/agilecustoms/release/commit/cb8427a782409bf377a2b07f4de516a8acc84f05))



## [0.14.5](https://github.com/agilecustoms/release/compare/v0.14.4...v0.14.5) (2025-07-06)


### Bug Fixes

* try changelog title w/ no extra empty lines ([219e986](https://github.com/agilecustoms/release/commit/219e9861cc2d3d48c978d983fe4ad057099235fb))



## [0.14.4](https://github.com/agilecustoms/release/compare/v0.14.3...v0.14.4) (2025-07-06)


### Bug Fixes

* try multi-line default value ([50265a0](https://github.com/agilecustoms/release/commit/50265a0f540d4c0cc0f502582d2b201366644272))



\\n\\n

## [0.14.3](https://github.com/agilecustoms/release/compare/v0.14.2...v0.14.3) (2025-07-06)


### Bug Fixes

* default changelog title2 ([b3965ad](https://github.com/agilecustoms/release/commit/b3965ad5b44156ea2880da3b6927fd4adb8f7c3b))



# Changelog\n\n

## [0.14.2](https://github.com/agilecustoms/release/compare/v0.14.1...v0.14.2) (2025-07-06)


### Bug Fixes

* default changelog title ([b985bd3](https://github.com/agilecustoms/release/commit/b985bd3421589391121346b52ada39876ff8ad79))



## [0.14.1](https://github.com/agilecustoms/release/compare/v0.14.0...v0.14.1) (2025-07-06)


### Bug Fixes

* add changelog title ([4ff90e5](https://github.com/agilecustoms/release/commit/4ff90e50766017bcb20dfb239752f57a4aa8276b))



# [0.14.0](https://github.com/agilecustoms/release/compare/v0.13.4...v0.14.0) (2025-07-06)


### Features

* changelog file and title ([6ae1928](https://github.com/agilecustoms/release/commit/6ae19280f0e29bde0d0bf909afab29a834082bd2))