# Verification commands (detect, then run)

| Signal | Build | Test | Lint/static |
|---|---|---|---|
| `go.mod` | `go build ./...` | `go test -race ./...` (or `make test`) | `go vet ./...`, `gofmt -l .`, `staticcheck ./...` if installed |
| `package.json` + `yarn.lock` | `yarn build` | `yarn test` if script exists | `yarn lint`, `yarn tsc -b` |
| `package.json` + `pnpm-lock.yaml` | `pnpm build` | `pnpm test` | `pnpm lint` |
| `package.json` + `package-lock.json` | `npm run build` | `npm test` | `npm run lint` |
| Swag annotations (`swag`/`docs/`) | `make swagger` or `swag init` → diff `docs/` | | |
| DB migrations dir | dry-run / apply on local DB if available | | |

Rules:
- Run from the module root that owns the change (multi-repo workspaces have many roots).
- Read the full output and exit code. "No test files" is not a pass for changed logic.
- If a command can't run (no DB, no creds), say exactly that — never imply it passed.
