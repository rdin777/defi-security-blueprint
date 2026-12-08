# Quantum Lab — DeFi Security Lab #4

Quantum FUD vs Reality: compute the resource gap between what breaking
secp256k1 needs (Shor) and what's actually built. No machine today is close;
the risk is a timeline, not a break.

🎥 Video (3 min): https://youtu.be/sCof4kizuIs
📝 Article: https://dev.to/rdin777/btc-fell-14-on-a-quantum-headline-nothing-was-broken-heres-the-math-pb5
📺 Ep1: https://youtu.be/XoatKImHejI · Ep2: https://youtu.be/LWCdl8o0R_M · Ep3: https://youtu.be/5N0ubYDDkWs

## Run

    python3 gap.py

## What it shows

| Quantity | Value |
|---|---|
| Best-case logical qubits (Shor, secp256k1) | 835 |
| Physical needed (surface code ~1000/logical) | 835,000 |
| Physical needed (color code ~23/logical) | 19,205 |
| Best built (Nov 2026 QEC demo) | 110 logical / 2,514 physical |
| Logical gap | 7.6x |
| Physical gap (surface) | 332x |

## Exposure

| Address type | Public key | Risk |
|---|---|---|
| P2PK / spent / reused | on-chain | exposed |
| never-spent P2PKH / P2WPKH | behind hash | protected until spend |

## Notes
notes/estimates.md · exposure.md · news.md · migration.md · takeaways.md
