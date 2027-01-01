# Contributing

Read the [Code of Conduct](CODE_OF_CONDUCT.md) and the step-by-step guide in [English](docs/en/topic-contributing.md) or [Português](docs/pt/topic-contributing.md). For security issues, follow the [security policy](SECURITY.md).

## Report a routing problem

[Search existing issues](https://github.com/trbros/named-routes/issues). Include the framework and version, Node.js version, operating system, package version, a minimal route tree and the call that failed. Show the expected and actual URL or TypeScript error. Replace private paths and real identifiers with sample values.

## Set up and test

Use Git, Node.js 22.12 or newer (22.18+ for TypeScript configuration files), Python 3 for documentation scripts and the pnpm version pinned in [package.json](package.json). Fork the repository and create a branch from `main`. Run the following commands at the root as needed.

```sh
corepack enable                 # if you use Corepack
pnpm install && pnpm build
pnpm format                     # Biome: format, organize imports, safe fixes
pnpm check                      # Biome lint + build + tests + TypeScript contracts
pnpm test:package               # MCP tests and the packed package
pnpm --dir examples/app-router install
pnpm test:next && pnpm test:vite  # real Next.js and Vite
pnpm exec playwright install chromium-headless-shell
pnpm test:e2e                   # every example from the packed tarball, in Chromium
pnpm run docs                   # after editing docs/content.json
pnpm docs:check
```

- `docs/content.json` is the single source for the website, every README and the topic
  pages in `docs/<code>/*.md`; `docs/groups.json` decides which page each section lands on.
  Edit every language together and never edit the generated Markdown by hand.
- Add regression tests for discovery or URL changes and a CHANGELOG entry under "Unreleased".
- Follow Biome (`biome.json`). A `biome-ignore` comment needs a reason, as in the
  control-character checks of `src/generator.ts`.
- Do not commit generated files (`dist/`, `routes.generated.ts`, `.next/`, demo builds).

## Send a pull request

Push your branch to your fork and [open a pull request](https://github.com/trbros/named-routes/compare) against `main`. Link the issue, show an example of the behaviour before and after, and list the framework adapters and checks you tested. Call out changes to generated types or public URLs that could affect existing applications.

See the [Apache 2.0 license](LICENSE) and [contributors](CONTRIBUTORS.md).
