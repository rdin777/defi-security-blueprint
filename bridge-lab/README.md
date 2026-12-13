# Bridge Lab — DeFi Security Lab #6

Nomad zero-root PoC: empty merkle proof → zero root → acceptable → drain entire TVL.
$1.1B across three bridges (Ronin keys / Wormhole verification / Nomad initialization).
Slither: 3 findings (style), 0 = the $190M bug. Initialization is a security boundary.

🎥 Video (6 min): https://youtu.be/RtOpR-k5lo0
📝 Article: https://dev.to/rdin777/11-billion-across-three-bridges-three-different-failures-and-the-cheapest-one-was-a-zero-2ek
📺 Ep1: https://youtu.be/XoatKImHejI · Ep2: https://youtu.be/LWCdl8o0R_M · Ep3: https://youtu.be/5N0ubYDDkWs · Ep4: https://youtu.be/sCof4kizuIs · Ep5: https://youtu.be/yAHPBWsWOfI

## Run

    forge test -vvv
    forge test --match-test testZeroRootDrain -vvvv
    slither .

## Contracts

| File | Role |
|---|---|
| src/Bridge.sol | faultyInit (zero root acceptable) + empty proof → zero root |
| src/BridgeFixed.sol | reject zero root + proper setRoot |
| src/Token.sol | bridged token (TVL) |

## Results

| Test | Outcome |
|---|---|
| testZeroRootDrain | TVL 190M → 0; attacker holds 190M |
| testFixedRejectsZeroRoot | empty proof reverts ("zero root") |
| Slither | 3 findings (style), 0 = the zero-root bug |

## Taxonomy

- **Ronin** (Mar 2022, ~$625M): 5/9 validator keys compromised (ops/keys)
- **Wormhole** (Feb 2022, ~$326M): spoofed sysvar bypassed verification
- **Nomad** (Aug 2022, ~$190M): trusted root = 0x00 marked valid (initialization)

## Takeaways
Never let zero/default mean "trusted"; initialization is a security boundary;
secure ops layer (keys, validators, verification), not just the contract.
