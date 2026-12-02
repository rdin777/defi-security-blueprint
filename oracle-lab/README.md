# Oracle Lab — DeFi Security Lab #2

Flash loan spot-price manipulation PoC: vulnerable lending vault, TWAP fix,
and a Slither false negative — 0 findings on a contract that loses $30k.

🎥 Video (3 min): https://youtu.be/LWCdl8o0R_M
📝 Article: https://dev.to/rdin777/i-turned-0-into-18428-in-one-transaction-and-slither-saw-nothing-nad
📺 Episode 1: https://youtu.be/XoatKImHejI

## Run

    forge test -vvv                            # attack + TWAP fix
    forge test --match-test testOracleAttack -vvvv
    slither . --detect reentrancy-eth          # 0 results

## Contracts

| File | Role |
|---|---|
| src/SimpleAMM.sol | constant-product pool + price accumulator |
| src/LendingVault.sol | vulnerable: prices collateral via spot |
| src/LendingVaultTWAP.sol | fixed: prices via TWAP oracle |
| src/TWAPOracle.sol | time-weighted average price |
| src/FlashLender.sol | flash loan capital (0.1% fee) |
| src/Attack.sol | pump -> deposit -> borrow -> dump -> repay |

## Results

| Test | Outcome |
|---|---|
| testOracleAttack | profit 18,428 USDC, bad debt 29,954 |
| testTWAP | TWAP stays 100, attack reverts |
| Slither | 0 findings on 8 contracts (false negative) |
