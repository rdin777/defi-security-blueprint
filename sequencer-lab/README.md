# L2 Sequencer Lab — DeFi Security Lab #10

L2 sequencer / stale-oracle (liveness) PoC: sequencer down freezes the price
feed; a lender reading latestAnswer() without uptime/staleness checks lends
against a dead price (1600 vs fair 800). Fix: sequencer uptime feed + staleness
bound + post-resume grace period. Slither: 0 findings. Tenth blind spot:
liveness / freshness of external feeds.

🎥 Video (3 min): https://youtu.be/GTG7TzyVqss
📝 Article: https://dev.to/rdin777/the-oracle-wasnt-manipulated-it-was-asleep-l2-sequencer-risk-and-the-tenth-blind-spot-13al
📺 Ep1: https://youtu.be/XoatKImHejI · Ep2: https://youtu.be/LWCdl8o0R_M · Ep3: https://youtu.be/5N0ubYDDkWs · Ep4: https://youtu.be/sCof4kizuIs · Ep5: https://youtu.be/yAHPBWsWOfI · Ep6: https://youtu.be/RtOpR-k5lo0 · Ep7: https://youtu.be/uOb8_RPIjfY · Ep8: https://youtu.be/li7QV395A_o · Ep9: https://youtu.be/bLFQXe9Utak

## Run

    forge test -vvv
    forge test --match-test testStale -vvvv
    slither .

## Contracts

| File | Role |
|---|---|
| src/Feeds.sol | mock sequencer uptime feed + freezable price feed |
| src/Lender.sol | trusts latestAnswer (vulnerable) + LenderFixed (uptime/staleness/grace) |

## Results

| Test | Outcome |
|---|---|
| testStale | lent 1600 vs fair 800; undercollateralized by 600 after resume |
| testFixed | reverts "sequencer down" while sequencer is down |
| Slither | 0 findings (no detector for missing uptime/staleness check) |

## Real world
Arbitrum sequencer 78-min outage (2023); Code4rena BendDAO "no sequencer-down
check"; Chainlink L2 Sequencer Uptime Feeds + grace period.

## Takeaways
Check sequencer uptime before using an L2 price; enforce staleness + grace;
treat external feeds as dependencies with their own failure modes.
