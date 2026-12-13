# Postman — repository guidance

Read the current [BTHWANI engineering instructions](https://github.com/samriqobth/platform/blob/main/AGENTS.md) from the authorized platform checkout or its integration branch before working here, together with relevant product and development references. This file adds only API-contract-specific context.

This repository owns BTHWANI API collections, specification sources, workflow examples and API reference inputs. Align changes with the owning implementation or an approved contract change, verify affected consumers and keep documentation in its owning source. Do not invent API behavior or commit real credentials, tokens, cookies, private identifiers or exported Vault data. Use isolated development environments and synthetic data for requests that mutate state.

Preserve this repository's existing scoped review restriction: agents must not merge pull requests. Changes to public API behavior, authentication, permissions, billing, financial records or production configuration require human escalation and review before implementation or acceptance, as applicable. Resolve material conflicts with the central instructions at their owner before the affected action. This is a local restriction, not a separate cross-project policy.

## Development and verification

- Follow the existing package manifest and collection tooling.
- Lint: `npm run postman:lint`.
- Run collections: `npm run postman:run` or scoped scripts `postman:run:fleetbase`, `postman:run:core`, `postman:run:storefront`, `postman:run:ledger`, and `postman:run:integrated-vendor` through npm.
- Match request/response schemas, authentication, validation, status codes, pagination and error behavior to the actual contracts. Verify compatibility and relevant negative paths.
- Link changes to the owning BTHWANI API/SDK/application PRs and update [guides](https://github.com/samriqobth/guides) or owning reference documentation where necessary. Upstream Fleetbase is a reference, not the default publication destination.
- Record actual verification and limitations on the existing work record. Never dispatch to an external repository or publish under upstream credentials as routine development.
