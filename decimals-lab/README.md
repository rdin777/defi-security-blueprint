# Decimals Lab — DeFi Security Lab #12

Decimal-mismatch / precision PoC: swap prices 6-decimal USDC as 18-decimal
(1e12x overpay). 0.1 USDC buys 50 WETH (fair 0.00005); 2000 USDC quotes as
1,000,000 WETH instead of 1. Fix: scale 6->18 (1e12) before pricing.
Slither: 9 findings (erc20-interface/locked-ether/constable/immutable) all
noise; 0 on the missing scale. Twelfth blind spot: unit consistency/precision.

🎥 Video (3.7 min): https://youtu.be/K1hxAEabf0A
📝 Article: https://dev.to/rdin777/500k-lost-to-a-decimal-point-decimals-mismatch-and-the-twelfth-blind-spot-46n9
📺 Ep1: https://youtu.be/XoatKImHejI · Ep2: https://youtu.be/LWCdl8o0R_M · Ep3: https://youtu.be/5N0ubYDDkWs · Ep4: https://youtu.be/sCof4kizuIs · Ep5: https://youtu.be/yAHPBWsWOfI · Ep6: https://youtu.be/RtOpR-k5lo0 · Ep7: https://youtu.be/uOb8_RPIjfY · Ep8: https://youtu.be/li7QV395A_o · Ep9: https://youtu.be/bLFQXe9Utak · Ep10: https://youtu.be/GTG7TzyVqss · Ep11: https://youtu.be/yK44yb70q4E

## Run

    forge test -vvv
    forge test --match-test testDrain -vvvv
    slither .

## Contracts

| File | Role |
|---|---|
| src/Tokens.sol | WETH (18 dec) + USDC (6 dec, approve/transferFrom) |
| src/Swap.sol | quoteBad (no scale, 1e12x) + quoteGood (scale 1e12) |

## Results

| Test | Outcome |
|---|---|
| testQuoteMismatch | bad 1,000,000 WETH vs good 1 WETH for 2000 USDC |
| testDrain | 0.1 USDC -> 50 WETH (fair 0.00005) |
| testGood | 2000 USDC -> exactly 1 WETH |
| Slither | 9 noise findings; 0 on missing scale |

## Takeaways
Normalize decimals at every token boundary; assert concrete amounts in tests;
never mix raw amounts of different decimals in one formula.
