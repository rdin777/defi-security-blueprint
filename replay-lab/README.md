# Signature Replay Lab — DeFi Security Lab #11

EIP-712 domain-separation PoC: a voucher signed for treasury A is replayed on
treasury B because the domain omits verifyingContract and chainId (bearer
voucher). Fix: bind chainId + verifyingContract; track used sigs per contract.
Slither flags timestamp / low-level / zero-check (noise), 0 on the bad domain.
Eleventh blind spot: signature scope / replayability.

🎥 Video (3.5 min): https://youtu.be/yK44yb70q4E
📝 Article: https://dev.to/rdin777/one-signature-drained-twice-eip-712-replay-and-the-eleventh-blind-spot-4a49
📺 Ep1: https://youtu.be/XoatKImHejI · Ep2: https://youtu.be/LWCdl8o0R_M · Ep3: https://youtu.be/5N0ubYDDkWs · Ep4: https://youtu.be/sCof4kizuIs · Ep5: https://youtu.be/yAHPBWsWOfI · Ep6: https://youtu.be/RtOpR-k5lo0 · Ep7: https://youtu.be/uOb8_RPIjfY · Ep8: https://youtu.be/li7QV395A_o · Ep9: https://youtu.be/bLFQXe9Utak · Ep10: https://youtu.be/GTG7TzyVqss

## Run

    forge test -vvv
    forge test --match-test testCrossContractReplay -vvvv
    slither .

## Contracts

| File | Role |
|---|---|
| src/Treasury.sol | domainBad (no scope, replayable) + domainGood (chainId+verifyingContract) |

## Results

| Test | Outcome |
|---|---|
| testCrossContractReplay | same sig cashed on B, drained 100 |
| testGoodDomainBlocksReplay | reverts "sig" on B (domain bound to A) |
| Slither | timestamp / low-level / zero-check noise; 0 on bad domain |

## Takeaways
Bind chainId + verifyingContract; track used sigs per contract; treat signatures
as scoped, never bearer tokens.
