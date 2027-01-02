<!-- Read [Contributing](https://github.com/trbros/named-routes/blob/main/CONTRIBUTING.md) and [Code of Conduct](https://github.com/trbros/named-routes/blob/main/CODE_OF_CONDUCT.md). Use fictional paths and route parameters. Omit private manifests, internal hosts and credentials. -->

## What changed and why

<!-- Link the issue if applicable (Fixes #123). Explain the problem, the change and any compatibility impact. -->

## How to verify

<!-- Give reproducible steps, expected and observed results. Include framework, Node.js and TypeScript versions. Show a sample route and generated URL. -->

## Validation

<!-- Keep relevant checks only. Mark a box after completing every item on that line. Note partial runs, failures and anything left to CI below. -->

- [ ] Reviewed the diff for unrelated files, private data and credentials.
- [ ] Added or updated regression tests for changed behaviour, or explained why tests do not apply.

### Package and integrations

- [ ] Ran `pnpm typecheck`, `pnpm check` (Biome, build, tests and type contracts) and `pnpm test:package` (MCP and packed install).
- [ ] For generated types, ran `pnpm ci:types` or reviewed the TypeScript matrix (5.4, 5.9, 6 and 7).
- [ ] For integrations, built the package, installed `examples/app-router` dependencies and ran `pnpm test:next` and `pnpm test:vite`.
- [ ] Ran `pnpm test:e2e` for the affected examples with Chromium. Listed the adapters tested and any changes to generated URLs, public types or base paths.

### Documentation and website

- [ ] Updated the changelog for user-facing changes. Edited multilingual documentation at its source and regenerated it with `pnpm run docs` when needed.
- [ ] Ran `pnpm locales:check`, `pnpm docs:check` and `pnpm llms:check` for affected content. Ran `pnpm lockfiles:check` for dependency changes.
- [ ] Ran `pnpm ci:website` for site changes (i18n, changelog, SEO, types and production build).
- [ ] Checked that build output and generated demo routes are excluded.

For a combined run after installing Chromium, use `python scripts/ci-local.py --e2e --lockfiles`. Review [package CI](https://github.com/trbros/named-routes/blob/main/.github/workflows/named-routes-ci.yml) and [framework E2E](https://github.com/trbros/named-routes/blob/main/.github/workflows/named-routes-e2e.yml) for platform coverage.

## Results and remaining gaps

<!-- Summarize local results, platforms tested, CI-only checks and any skipped steps with reasons. Include redacted evidence when useful. -->
