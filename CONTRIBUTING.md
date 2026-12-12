# Contributing

Thank you for helping. These rules apply to every repository of the Click Ambassador organization unless its own
CONTRIBUTING.md says otherwise.

## What lives where

- The API is described by one document, mirrored in [clickambassador/openapi](https://github.com/clickambassador/openapi).
  It is never edited by hand: a mistake in it is fixed in the API. Report it as an issue there.
- Each SDK has two kinds of code. **Generated** code (the typed operations and models) is rewritten from the OpenAPI
  document by a script in the repository: do not edit it, change the generator or report the document. **Hand-written**
  code (transport, retries, errors, pagination, auth) is where pull requests are welcome.

## Before you open a pull request

1. Open an issue first for anything larger than a small fix, so we can agree on the approach.
2. Keep the change small and about one thing. Add or update a test when you change behaviour.
3. Run the repository's checks (its README says how). CI must pass.
4. If you changed the generator, regenerate and commit the result in the same pull request.
5. Add a line to `CHANGELOG.md` under "Unreleased" when users would notice the change.

## Behaviour every client shares

A change that makes one language differ from the others will be declined. All clients read the token from
`CLICKAMBASSADOR_API_KEY` and the base URL from `CLICKAMBASSADOR_BASE_URL`; retry only what is safe to retry (429, 5xx
and network errors, for idempotent requests or requests with an `Idempotency-Key`); send an `Idempotency-Key` on every
call that changes something; map `error.code` to typed errors; and treat money as integer cents, never floats.

## Never commit

Tokens (`ca_org_...`, `ca_cre_...`), conversion secrets (`cas_...`), `.env` files, or real people's data in fixtures and
examples. Tests run against mocks built from the OpenAPI document, not against production.

## Licence and conduct

Contributions are accepted under the repository's licence (MIT). By contributing you agree to the
[Code of Conduct](CODE_OF_CONDUCT.md). Security problems go to security@clickambassador.com, not to issues.
