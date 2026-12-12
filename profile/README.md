# Click Ambassador

[Click Ambassador](https://clickambassador.com) is a creator-distribution marketplace: businesses run **clipping
campaigns** (paid per verified view) and **ambassador campaigns** (paid per referral outcome). Creators join, publish,
earn and get paid.

Everything a person can do in the dashboard, a program or an AI agent can do through the API, for both audiences:

| You are | You can | Token |
| --- | --- | --- |
| **A business** | Create, fund and run campaigns; find and invite creators; review applications and publications; report conversions; read analytics; pay | Organization token, `ca_org_...` |
| **A creator** | Find and join campaigns; submit publications; share referral links; track earnings; request payouts; sell packages | Personal creator token, `ca_cre_...` |

Create a token at **https://clickambassador.com/developers**, or let a person approve one from a terminal with device login.

## Start here

| | |
| --- | --- |
| Guides | https://clickambassador.com/developers |
| API reference | https://clickambassador.com/developers/api (about 206 operations: 112 business, 79 creator, 15 for both) |
| For AI agents | https://clickambassador.com/llms.txt |
| OpenAPI 3.1 document | [`clickambassador/openapi`](https://github.com/clickambassador/openapi): `openapi.json`, YAML, the operations index, a changelog with breaking changes called out. Live at `https://clickambassador.com/api/v1/openapi.json` |
| Postman, `.http` files, curl | [`clickambassador/postman`](https://github.com/clickambassador/postman): a collection with every operation, plus the ten most common flows of each audience |

```sh
# No token needed: the public marketplace and the list of operations
curl https://clickambassador.com/api/v1/public/campaigns
curl https://clickambassador.com/api/v1/operations

# With a token
curl https://clickambassador.com/api/v1/me -H "Authorization: Bearer $CLICKAMBASSADOR_API_KEY"
```

## MCP server

One tool per operation, for Claude, ChatGPT, Cursor and any other MCP client.

| | |
| --- | --- |
| Hosted | `https://clickambassador.com/api/mcp` (Streamable HTTP, `Authorization: Bearer <token>`) |
| Local | `npx -y @clickambassador/mcp` (from [`clickambassador-js`](https://github.com/clickambassador/clickambassador-js)) |

## CLI

```sh
npm install -g @clickambassador/cli
ca login          # a person approves in the browser; no token to copy
ca campaigns list
```

Source: [`clickambassador-js`](https://github.com/clickambassador/clickambassador-js).

## SDKs

Every SDK covers every operation for both audiences, and behaves the same way: it reads `CLICKAMBASSADOR_API_KEY`,
retries only what is safe to retry, sends an `Idempotency-Key` on every call that changes something, raises typed
errors, iterates pages, supports dry runs, and treats money as integer cents. Each is generated from the OpenAPI
document and released with a build-provenance attestation.

| Language | Repository | Install | Status |
| --- | --- | --- | --- |
| TypeScript / JavaScript | [`clickambassador-js`](https://github.com/clickambassador/clickambassador-js) | `npm install @clickambassador/sdk` | On npm |
| Python | [`clickambassador-python`](https://github.com/clickambassador/clickambassador-python) | `pip install git+https://github.com/clickambassador/clickambassador-python@v0.1.0` | Install from GitHub |
| Go | [`clickambassador-go`](https://github.com/clickambassador/clickambassador-go) | `go get github.com/clickambassador/clickambassador-go@v0.1.0` | On the Go module proxy |
| Ruby | [`clickambassador-ruby`](https://github.com/clickambassador/clickambassador-ruby) | `gem "clickambassador", git: "https://github.com/clickambassador/clickambassador-ruby", tag: "v0.1.1"` | Install from GitHub |
| PHP | [`clickambassador-php`](https://github.com/clickambassador/clickambassador-php) | `composer config repositories.clickambassador vcs https://github.com/clickambassador/clickambassador-php && composer require clickambassador/clickambassador:^0.1` | Install from GitHub |
| Java | [`clickambassador-java`](https://github.com/clickambassador/clickambassador-java) | `com.github.clickambassador:clickambassador-java:v0.1.0` from `https://jitpack.io` | Install from GitHub (JitPack) |
| Kotlin | [`clickambassador-kotlin`](https://github.com/clickambassador/clickambassador-kotlin) | `com.github.clickambassador:clickambassador-kotlin:v0.1.0` from `https://jitpack.io` | Install from GitHub (JitPack) |
| C# / .NET | [`clickambassador-dotnet`](https://github.com/clickambassador/clickambassador-dotnet) | The `.nupkg` attached to the [release](https://github.com/clickambassador/clickambassador-dotnet/releases); see its README | Install from GitHub |
| Rust | [`clickambassador-rust`](https://github.com/clickambassador/clickambassador-rust) | `clickambassador = { git = "https://github.com/clickambassador/clickambassador-rust", tag = "v0.1.0" }` | Install from GitHub |
| Swift | [`clickambassador-swift`](https://github.com/clickambassador/clickambassador-swift) | `.package(url: "https://github.com/clickambassador/clickambassador-swift.git", from: "0.1.0")` | Swift Package Manager |
| Dart / Flutter | [`clickambassador-dart`](https://github.com/clickambassador/clickambassador-dart) | `git: { url: https://github.com/clickambassador/clickambassador-dart.git, ref: v0.1.0 }` in `pubspec.yaml` | Install from GitHub |
| Elixir | [`clickambassador-elixir`](https://github.com/clickambassador/clickambassador-elixir) | `{:clickambassador, github: "clickambassador/clickambassador-elixir", tag: "v0.1.0"}` | Install from GitHub |

Each repository's README has the current install line and a 60-second quickstart for a business and for a creator.

## Quickstarts and skills

- **Quickstarts** (clone, set one variable, run):
  - [`quickstart-node`](https://github.com/clickambassador/quickstart-node): TypeScript on Node
  - [`quickstart-python`](https://github.com/clickambassador/quickstart-python): Python, with tool calling
  - [`quickstart-nextjs`](https://github.com/clickambassador/quickstart-nextjs): Next.js app for a business
  - [`quickstart-cli`](https://github.com/clickambassador/quickstart-cli): CLI and campaign-as-code in CI
  - [`quickstart-mcp`](https://github.com/clickambassador/quickstart-mcp): MCP configs for Claude Code, Claude Desktop, Cursor, VS Code
  - [`quickstart-creator-agent`](https://github.com/clickambassador/quickstart-creator-agent): autonomous creator agent
  - [`quickstart-business-agent`](https://github.com/clickambassador/quickstart-business-agent): autonomous business agent
- **Agent skills**: instructions that teach an AI agent the business and creator workflows, plus a Claude Code plugin, in
  [`clickambassador-skills`](https://github.com/clickambassador/clickambassador-skills).

## Good to know

- **Money** is integer cents next to a currency. Operations that move money need the `money:write` scope and count
  against the token's optional daily cap.
- **Idempotency**: send `Idempotency-Key` on any call that changes something; a repeat within 24 hours returns the
  first result.
- **Dry run**: where an operation supports it, `dry_run=true` validates and answers as the real call would, changing
  nothing.
- **Errors**: `{ "error": { "code", "message", "details"? } }` with `unauthorized`, `forbidden`, `not_found`, `invalid`,
  `conflict`, `rate_limited`, `unsupported` or `internal`. 600 requests a minute per token.

## Help and security

Questions: [SUPPORT.md](https://github.com/clickambassador/.github/blob/main/SUPPORT.md). Contributing:
[CONTRIBUTING.md](https://github.com/clickambassador/.github/blob/main/CONTRIBUTING.md). Security problems go to
**security@clickambassador.com**, never to a public issue.
