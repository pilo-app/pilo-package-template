# Pilo package template

A starting point for publishing your own packages to [Pilo](https://pilo.app). It holds one Action and one Template
that pass the checks as they are.

| Path | What it is |
| --- | --- |
| `packages/hello-web` | A service: a Compose file, a deploy script, settings and outputs |
| `templates/hello-stack` | A Template that places that service on a Board, already configured |

## Start

1. Press **Use this template** on GitHub and clone your copy.
2. Replace `your-name` with your publisher handle in every file.
3. Follow [Publish your first package](https://github.com/pilo-app/pilo-packages/blob/main/docs/guides/publishing.md).

The Template pins the exact content of the package it uses. After any change to `hello-web`, run `scripts/check.sh`;
it prints the new digest to put in `template.yaml`.
