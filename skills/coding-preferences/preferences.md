# Coding preferences

## General

## Python

- Logic used only inside one method: compute it once as a local variable in that method instead of adding a module-level helper function (2026-11-19)

## TypeScript

- Name a method or variable after the exact value it returns or holds (`findCompanyReferenceId` for a `providerReferenceId`), not a looser concept like `companyId` (2026-12-02)

## Tests
- No standalone model-validation test next to test_response_body (e.g. 'report is required'); fold the case into the parametrized test or delete it as fixed config (2026-11-24).

## Git / PRs
