# MEV Lab — DeFi Security Lab #7

Sandwich attack PoC: front-run + victim + back-run in one block. Constant-product
AMM is correct; the profit comes from ordering, not a bug. Slither: 13 findings
(incl. a benign reentrancy scare), 0 = the sandwich. Seventh blind spot: ordering/mempool.

🎥 Video (5 min): https://youtu.be/uOb8_RPIjfY
📝 Article: https://dev.to/rdin777/i-sandwiched-a-swap-in-one-block-and-slithers-13-findings-missed-it-2e91
📺 Ep1: https://youtu.be/XoatKImHejI · Ep2: https://youtu.be/LWCdl8o0R_M · Ep3: https://youtu.be/5N0ubYDDkWs · Ep4: https://youtu.be/sCof4kizuIs · Ep5: https://youtu.be/yAHPBWsWOfI · Ep6: https://youtu.be/RtOpR-k5lo0

## Run

    forge test -vvv
    forge test --match-test testSandwich -vvvv
    slither .

## Contracts

| File | Role |
|---|---|
| src/AMM.sol | constant-product pool (correct code) |
| src/Sandwich.sol | front() + back() around victim swap |
| src/Token.sol | plain ERC20 (no callbacks) |

## Results

| Test | Outcome |
|---|---|
| testSandwich | victim 90 -> 41; attacker profit 56 |
| testSlippageProtects | 1% minOut makes sandwiched swap revert |
| Slither | 13 findings (benign reentrancy / unused-return / style), 0 = sandwich |

## Defense
Set slippage (minOut); submit privately (Flashbots Protect); short deadlines;
commit-reveal / TWAP orders. Make ordering unprofitable or invisible.
