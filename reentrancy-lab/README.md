# Reentrancy Lab — DeFi Security Lab #1

Classic reentrancy PoC: vulnerable vault, attacker, two fixes, and a Slither
experiment — including a false positive on a mutex-protected contract.

🎥 Video (4 min): https://youtu.be/XoatKImHejI
📝 Article: https://dev.to/rdin777/i-drained-a-smart-contract-in-one-transaction-and-slither-saw-it-coming-mostly-4dlf

## Run

    forge build
    forge test --match-test testExploit -vvvv   # recursive drain trace
    forge test                                  # all 3 tests
    slither . --detect reentrancy-eth           # 2 findings

## Contracts

| File | Role |
|---|---|
| src/EtherStore.sol | vulnerable: Interaction before Effect |
| src/EtherStoreCEI.sol | fixed: Checks-Effects-Interactions |
| src/EtherStoreGuard.sol | fixed: mutex (Slither false-positives here) |
| src/Attack.sol | reentrancy attacker via receive() |

## Slither vs Reality

| Contract | Slither | PoC test | Verdict |
|---|---|---|---|
| EtherStore | flagged | drained | true positive |
| EtherStoreCEI | clean | attack reverts | true negative |
| EtherStoreGuard | flagged | attack reverts | **false positive** |

Slither sees patterns, not behavior. Read-only and cross-contract
reentrancy stay invisible to it — episode 2.
