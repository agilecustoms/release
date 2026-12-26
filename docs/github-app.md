# GitHub App setup

Step-by-step setup of a GitHub App to release with (inputs `app-client-id`, `app-private-key`)
instead of a PAT. Why an App is better, see [Authorization and security][authorization-app].
One App serves all repos of the org: steps 1-3 are done once, steps 4-5 have parts done per repo (or with IaC)

## 1. Create the App

Org settings > Developer settings > GitHub Apps > [New GitHub App]
- GitHub App name: `my-company-release` (must be unique across GitHub)
- Homepage URL: `https://github.com/my-company`
- Webhook: uncheck "Active"
- Repository permissions: `Contents "Read and write"` (`Metadata "Read-only"` is added automatically), nothing else
- Where can this GitHub App be installed: "Only on this account"
- [Create GitHub App]

On the App page (General) note:
- "Client ID" (`Iv23...`): input `app-client-id`, not a secret
- "App ID" (number): not needed in the UI, only to add the App to rulesets by API or IaC, not a secret

## 2. Generate a private key

Same page > Private keys > [Generate a private key]: browser downloads `.pem` file

## 3. Install the App

Left menu "Install App" > [Install] next to your org > "All repositories" (or "Only select repositories") > [Install].
"All repositories" is fine: each token the action mints is scoped to the repo being released anyway,
and a new repo needs no change of the App

## 4. Store the client ID and the private key

- Add the private key (content of the `.pem` file) as secret `RELEASE_APP_PRIVATE_KEY`
  in environment `release` of each repo: Repo Settings > Environments > `release` > Environment secrets.
  Only jobs of protected branches can read it, see [Authorization and security][authorization].
  GitHub has no environment secrets at org level, so it is per repo (or with IaC)
- Put the client ID in org variable `RELEASE_APP_CLIENT_ID`: Org Settings > Secrets and variables > Actions > Variables.
  It is not a secret, so it can also be right in the workflow
- Delete the `.pem` file. If you need the key later (a new repo), keep it in a secret manager, not on disk

## 5. Let the App bypass the rulesets

The release pushes a commit to the protected branch and creates tags,
so the App must be in the bypass list of both rulesets: branches and tags.
For each ruleset (in repo Settings, or in org Settings if rulesets are defined at org level):
1. Settings > Rules > Rulesets > open the ruleset
2. Bypass list > [Add bypass] > find `my-company-release` (listed among apps) > [Add selected]
3. In the bypass list set its mode to "Always allow" (not "For pull requests only"): the release pushes directly
4. [Save changes]

If the PAT owner is in the bypass list only to release (e.g. role "Organization admin"),
remove that bypass once all repos release with the App, then delete the PAT

## 6. Use it in the workflow

```yaml
jobs:
  Release:
    runs-on: ubuntu-latest
    environment: release
    steps:
      - name: Checkout
        uses: actions/checkout@v7
        with:
          persist-credentials: false

      - name: Release
        uses: agilecustoms/release@v7
        with:
          app-client-id: ${{ vars.RELEASE_APP_CLIENT_ID }}
          app-private-key: ${{ secrets.RELEASE_APP_PRIVATE_KEY }}
```

Check the first release: the GitHub release author is the App (`my-company-release[bot]`)

## Key rotation

App page > Private keys > [Generate a private key], repeat step 4 for all repos,
then delete the old key on the App page. Do the same at once if the key leaks

[authorization]: ./authorization.md
[authorization-app]: ./authorization.md#github-app-instead-of-pat-recommended
