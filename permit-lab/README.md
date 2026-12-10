# Permit Lab — DeFi Security Lab #5

EIP-2612 permit phishing PoC: one off-chain signature, submitted on-chain
with transferFrom, drains the wallet. The token code is correct; the human
was tricked. Slither: 8 findings, none of them the drain (noise != signal).

🎥 Video (5 min): https://youtu.be/yAHPBWsWOfI
📝 Article: https://dev.to/rdin777/i-drained-a-wallet-with-one-signature-and-slithers-8-findings-were-all-noise-34p
📺 Ep1: https://youtu.be/XoatKImHejI · Ep2: https://youtu.be/LWCdl8o0R_M · Ep3: https://youtu.be/5N0ubYDDkWs · Ep4: https://youtu.be/sCof4kizuIs

## Run

    forge test -vvv
    forge test --match-test testPermitPhish -vvvv
    slither .

## Contracts

| File | Role |
|---|---|
| src/PermitToken.sol | ERC20 + EIP-2612 permit (correct code) |
| src/Drainer.sol | permit + transferFrom = drain in one tx |

## Results

| Test | Outcome |
|---|---|
| testPermitPhish | victim 100,000 -> 0; drainer holds 100,000 |
| testSpenderBound | drainer transferFrom reverts (permit bound to legit spender) |
| Slither | 8 findings, 0 = the drain (unchecked-transfer / timestamp / style) |

## Defend the human layer
Read every signature (spender, value, deadline); never blind-sign;
revoke stale approvals; hardware clear-signing.
