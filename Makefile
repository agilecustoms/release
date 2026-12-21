# workflows (actionlint, incl. shellcheck of 'run:' scripts). Needs actionlint, see Confluence "Basic setup"
lint-gha:
	@actionlint

# scripts (shellcheck: actionlint doesn't check them)
lint-sh:
	@shellcheck scripts/*.sh test/*.sh

# scripts with stubbed CLIs (gh), no network; E2E tests run only in CI
.PHONY: test
test:
	@bash test/scripts.test.sh
