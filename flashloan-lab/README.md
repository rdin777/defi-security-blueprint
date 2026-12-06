# Flash Loan Lab — DeFi Security Lab #3

Flash-loan governance takeover PoC: buy a supermajority for one transaction,
vote the treasury to yourself, repay. Fixed with a timelock.
Slither: 0 findings on 9 contracts — a design bug is invisible to static analysis.

🎥 Video (4 min): https://youtu.be/5N0ubYDDkWs
📝 Article: https://dev.to/rdin777/i-voted-a-treasury-empty-in-one-transaction-and-slither-saw-nothing-again-1peb
📺 Episode 1: https://youtu.be/XoatKImHejI
📺 Episode 2: https://youtu.be/LWCdl8o0R_M

## Run

    forge test -vvv                              # attack + timelock fix
    forge test --match-test testGovernanceAttack -vvvv
    slither . --detect reentrancy-eth            # 0 results

## Contracts

| File | Role |
|---|---|
| src/Silo.sol | deposit USDC -> mint GOV votes 1:1 |
| src/Governance.sol | vulnerable: current-balance votes + instant 2/3 execute |
| src/GovernanceTimelock.sol | fixed: execute delayed 2 days |
| src/Treasury.sol | holds funds, governance-only drain |
| src/FlashLender.sol | flash loan capital (0.1% fee) |
| src/Attack.sol | borrow -> buy votes -> propose -> vote -> execute -> repay |

## Results

| Test | Outcome |
|---|---|
| testGovernanceAttack | profit 99,900 USDC, treasury 0 |
| testTimelock | attack reverts on "timelock" |
| Slither | 0 findings on 9 contracts (design bug invisible) |
