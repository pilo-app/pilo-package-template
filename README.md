# Pilo package template

A starting point for publishing your own packages to [Pilo](https://pilo.app). It holds one Action and one Template
that pass the checks as they are.

| Path | What it is |
| --- | --- |
| `packages/hello-web` | A service: a Compose file, a deploy script, settings and outputs |
| `templates/hello-stack` | A Template that places that service on a Board, already configured |

## Start

1. Press **Use this template** on GitHub and clone your copy.
2. Replace `your-name` with the ID of your publisher in every file. You make a publisher in Pilo, under **Settings →
   Publisher**.
3. [Install the `pilo` command](https://github.com/pilo-app/pilo-packages/blob/main/docs/guides/publishing.md#1-install-the-pilo-command)
   and sign in with `pilo login`. Then run `scripts/check.sh`. It prints a new digest, since the name has changed; put
   it in `templates/hello-stack/template.yaml`.
4. Try the service in one of your own projects, where nobody else sees it:

   ```sh
   pilo pkg dev packages/hello-web
   ```

5. Publish the service, then the Template that uses it:

   ```sh
   pilo pkg publish packages/hello-web
   pilo pkg publish templates/hello-stack
   ```

To publish from GitHub Actions instead, set the two secrets named in `.github/workflows/publish.yml`. The
[guide](https://github.com/pilo-app/pilo-packages/blob/main/docs/guides/publishing.md#7-publish-from-github-actions)
says how to make them.

The Template pins the exact content of the package it uses. After any change to `hello-web`, run `scripts/check.sh`;
it prints the digest to put in `template.yaml`.
