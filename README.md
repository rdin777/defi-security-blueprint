DeFi Security Blueprint

*If this research helped you, please consider giving it a ⭐ Star.*

This repository contains a set of architectural patterns and best practices for minimizing risks in DeFi protocols. The goal of the project is to transition from reactive security to **"Security by Design."**

## Core Principles (Defense-in-Depth)

The system is built upon three levels of defense:

- **Infrastructure Protection**
  - **Time-Lock (48h):** A delay in the execution of critical transactions.
  - **Multi-Role Access Control (RBAC):** Separation of administrator privileges into functional domains.

- **Logical Code Protection**
  - **Circuit Breakers (Pause):** Built-in "breakers" to immediately stop suspicious activity.
  - **Invariant Checks:** Automatic system integrity checks (e.g., checking balances before/after executing a function).

- **Monitoring and Anomaly Protection**
  - **TVL Guardrails:** Automatically limits the amount of funds withdrawn within a single block.
  - **Off-chain Validation:** Uses Gnosis Safe + additional oracles to confirm the legitimacy of transactions.

## Case Study: Incident Analysis

The project includes analyzing critical vulnerabilities, such as Radiant Capital, with the goal of implementing preventative measures:

- **Vector Analysis:** Phishing and Development Environment Compromise.
- **Conclusion:** Why Transaction Simulation Is Insufficient If a Developer's Workstation Is Compromised.
- **Solution:** Implementation of Hardware Security Keys and Strict Policies for Transaction Signing.

*[New Section Added]*  
We have expanded our analysis to include recent high-profile incidents that highlight evolving attack vectors and persistent security challenges in the DeFi space:

- **Aurora Finance (June 2026):** Reentrancy combined with a critical configuration flaw (`mockMode` enabled in production) led to a significant loss. This case underscores the importance of robust CI/CD checks and separation of concerns between testing and production environments.
- **Morpho (April 2024):** A vulnerability in permissionless pool creation allowed attackers to deploy fake oracles, demonstrating the risks associated with truly open protocols without adequate safeguards.
- **Radiant Capital (March 2025):** Cross-chain synchronization logic errors were exploited, highlighting the complexity and risks inherent in multi-chain systems.

For detailed technical breakdowns of these and other incidents, see the dedicated **[Case Studies Documentation](./case_studies_new.md)**.

## Resources & Checklists

To aid in implementing secure practices and conducting thorough audits, we provide structured resources:

- **Security Checklist:** A comprehensive checklist covering various aspects of DeFi protocol security, including permissionless features, oracle integrity, cross-chain considerations, and configuration management.
  - See the full list: **[Security Checklist v2](./security_checklist_v2.md)**.

## Roadmap

- [ ] Implementation of a sample Timelock contract (`SecurityTimelock.sol`).
- [ ] Description of the RBAC (Role-Based Access Control) structure.
- [ ] Collection of checklists for smart contract auditing. 


Markdown
## Code Examples

This section presents reference implementations of security mechanisms:
- **`SecurityTimelock.sol`**: A contract featuring a 48-hour execution delay for critical operations. This prevents the possibility of instant pool depletion in the event that administrative keys are compromised.

## 🚀 Stay Updated
Found this research useful?
* **Star ⭐** this repo to keep track of it.
* **Follow me** on GitHub for more DeFi security research.
* **Fork** it if you want to run your own experiments.

### ☕ Support the Research
If you appreciate the work and want to support further security research:

<img src="456.PNG" alt="Donate QR" width="200"/>

**Wallet Address (ETH/EVM):** 0xBDDD7973D0DE27B715A4A5cbdb87d0DF78757b3A 



---

## 🔬 DeFi Security Lab — video + article series

Runnable PoCs, each paired with a 4-minute video and a full write-up.

| # | Topic | Lab | Video | Article |
|---|-------|-----|-------|---------|
| 1 | Reentrancy | [reentrancy-lab](reentrancy-lab/) | [YouTube](https://youtu.be/XoatKImHejI) | [DEV TO](https://dev.to/rdin777/i-drained-a-smart-contract-in-one-transaction-and-slither-saw-it-coming-mostly-4dlf) |
| 2 | Oracle manipulation | [oracle-lab](oracle-lab/) | [YouTube](https://youtu.be/LWCdl8o0R_M) | [DEV TO](https://dev.to/rdin777/i-turned-0-into-18428-in-one-transaction-and-slither-saw-nothing-nad) |
| 3 | Flash loan governance | [flashloan-lab](flashloan-lab/) | [YouTube](https://youtu.be/5N0ubYDDkWs) | [DEV TO](https://dev.to/rdin777/i-voted-a-treasury-empty-in-one-transaction-and-slither-saw-nothing-again-1peb) |
| 4 | Quantum FUD vs reality | [quantum-lab](quantum-lab/) | [YouTube](https://youtu.be/sCof4kizuIs) | [DEV TO](https://dev.to/rdin777/btc-fell-14-on-a-quantum-headline-nothing-was-broken-heres-the-math-pb5) |
| 5 | Permit phishing | [permit-lab](permit-lab/) | [YouTube](https://youtu.be/yAHPBWsWOfI) | [DEV TO](https://dev.to/rdin777/i-drained-a-wallet-with-one-signature-and-slithers-8-findings-were-all-noise-34p) |
| 6 | Bridge hacks | [bridge-lab](bridge-lab/) | [YouTube](https://youtu.be/RtOpR-k5lo0) | [DEV TO](https://dev.to/rdin777/11-billion-across-three-bridges-three-different-failures-and-the-cheapest-one-was-a-zero-2ek) |
| 7 | MEV / sandwich | [mev-lab](mev-lab/) | [YouTube](https://youtu.be/uOb8_RPIjfY) | [DEV TO](https://dev.to/rdin777/i-sandwiched-a-swap-in-one-block-and-slithers-13-findings-missed-it-2e91) |
| 8 | ERC4626 inflation | [vault-lab](vault-lab/) | [YouTube](https://youtu.be/li7QV395A_o) | [DEV TO](https://dev.to/rdin777/i-stole-a-depositors-entire-deposit-with-1-wei-and-slithers-5-findings-missed-it-11nc) |
| 9 | Read-only reentrancy | [readonly-lab](readonly-lab/) | [YouTube](https://youtu.be/bLFQXe9Utak) | [DEV TO](https://dev.to/rdin777/i-drained-a-lender-with-one-callback-and-slither-flagged-the-wrong-contract-5ajd) |
| 10 | L2 sequencer / stale oracle | [sequencer-lab](sequencer-lab/) | [YouTube](https://youtu.be/GTG7TzyVqss) | [DEV TO](https://dev.to/rdin777/the-oracle-wasnt-manipulated-it-was-asleep-l2-sequencer-risk-and-the-tenth-blind-spot-13al) |
| 11 | Signature replay / EIP-712 | [replay-lab](replay-lab/) | [YouTube](https://youtu.be/yK44yb70q4E) | [DEV TO](https://dev.to/rdin777/one-signature-drained-twice-eip-712-replay-and-the-eleventh-blind-spot-4a49) |
| 12 | Decimals / precision | [decimals-lab](decimals-lab/) | [YouTube](https://youtu.be/K1hxAEabf0A) | [DEV TO](https://dev.to/rdin777/500k-lost-to-a-decimal-point-decimals-mismatch-and-the-twelfth-blind-spot-46n9) |
