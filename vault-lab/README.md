# Vault Lab — DeFi Security Lab #8

ERC4626 inflation / first-depositor PoC: deposit 1 wei -> donate -> next deposit
rounds to 0 shares -> attacker redeems everything. Balance-based totalAssets is
the attack surface; virtual shares/assets offset is the fix. Slither: 5 findings
(reentrancy-benign x2 / style), 0 = the inflation. Eighth blind spot: rounding.

🎥 Video (6 min): https://youtu.be/li7QV395A_o
📝 Article: https://dev.to/rdin777/i-stole-a-depositors-entire-deposit-with-1-wei-and-slithers-5-findings-missed-it-11nc
📺 Ep1: https://youtu.be/XoatKImHejI · Ep2: https://youtu.be/LWCdl8o0R_M · Ep3: https://youtu.be/5N0ubYDDkWs · Ep4: https://youtu.be/sCof4kizuIs · Ep5: https://youtu.be/yAHPBWsWOfI · Ep6: https://youtu.be/RtOpR-k5lo0 · Ep7: https://youtu.be/uOb8_RPIjfY

## Run

    forge test -vvv
    forge test --match-test testInflation -vvvv
    slither .

## Contracts

| File | Role |
|---|---|
| src/Vault.sol | balance-based ERC4626 (vulnerable to donation inflation) |
| src/VaultFixed.sol | virtual shares/assets offset (OZ-style _decimalsOffset) |
| src/Token.sol | plain ERC20 |

## Results

| Test | Outcome |
|---|---|
| testInflation | victim shares 0; attacker redeemed 2 |
| testFixed | victim shares 1999 (>0); attacker donation becomes loss |
| Slither | 5 findings (reentrancy-benign x2 / constable / immutable), 0 = inflation |

## Nuance
Internal-accounting totalAssets is accidentally immune to donation inflation;
balance-based (the ERC4626 standard) is not. The failing first test was the lesson.

## Takeaways
Virtual shares / dead shares before launch; assume anyone can donate to your
balance; test the empty-vault first-depositor case.
