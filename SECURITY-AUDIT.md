# Security Audit Summary

Date: 2026-08-13

Summary

- `npm audit` reports 11 low-severity vulnerabilities (dev/prod combined).
- Root cause: transitive dependency `elliptic` (vulnerable) pulled in by `@ethersproject/*` and several `@nomicfoundation/*` packages.

Vulnerable packages (summary)

- elliptic — advisory: GHSA-848j-6mx2-7j84 (no fix available).
- @ethersproject/abi
- @ethersproject/abstract-provider
- @ethersproject/abstract-signer
- @ethersproject/hash
- @ethersproject/signing-key
- @ethersproject/transactions
- @nomicfoundation/hardhat-ignition
- @nomicfoundation/hardhat-ignition-viem
- @nomicfoundation/hardhat-toolbox-viem
- @nomicfoundation/hardhat-verify

Notes and recommended actions

- These are all low-severity and mostly affect developer tooling; risk to runtime production environments is low if these packages are not bundled into production artifacts.
- Best conservative approach: track upstream fixes and upgrade when non-breaking releases are available.
- If you accept breaking changes, run `npm audit fix --force` (may upgrade to incompatible versions).
- To generate a machine-readable audit report run:

```powershell
npm audit --json > audit-report.json
```

- To re-run automatic fixes for safe updates:

```powershell
npm audit fix
```

- To force fixes (risky):

```powershell
npm audit fix --force
```

- If you want me to attempt an aggressive fix now, I can try `npm audit fix --force` and then run the test suite, but it may require code changes.

Recommended immediate step

- Continue development; schedule dependency updates and re-run `npm audit` periodically, or allow me to open issues/PRs against the affected packages.

Contact

- I can attempt targeted upgrades, force fixes, or open issues with maintainers — tell me which you'd prefer.
