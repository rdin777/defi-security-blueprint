# Read-Only Reentrancy Lab — DeFi Security Lab #9

Cross-contract read-only reentrancy (Curve-style): pool reduces supply before
balance, sends ETH mid-update; a lender reading virtualPrice() in the callback
over-lends. Reentrancy lives in the pool; the victim is the reader (lender).
Slither: 9 findings (flags the pool), 0 on the lender. Ninth blind spot:
cross-contract read-only state.

🎥 Video (3 min): https://youtu.be/bLFQXe9Utak
📝 Article: https://dev.to/rdin777/i-drained-a-lender-with-one-callback-and-slither-flagged-the-wrong-contract-5ajd
📺 Ep1: https://youtu.be/XoatKImHejI · Ep2: https://youtu.be/LWCdl8o0R_M · Ep3: https://youtu.be/5N0ubYDDkWs · Ep4: https://youtu.be/sCof4kizuIs · Ep5: https://youtu.be/yAHPBWsWOfI · Ep6: https://youtu.be/RtOpR-k5lo0 · Ep7: https://youtu.be/uOb8_RPIjfY · Ep8: https://youtu.be/li7QV395A_o

## Run

    forge test -vvv
    forge test --match-test testReadOnly -vvvv
    slither .

## Contracts

| File | Role |
|---|---|
| src/Pool.sol | supply-first/balance-later withdraw (vulnerable) + PoolFixed (CEI) |
| src/Lender.sol | reads pool.virtualPrice() as oracle (the victim) |
| src/Attacker.sol | withdraw -> receive() -> borrow at inflated price |

## Results

| Test | Outcome |
|---|---|
| testReadOnly | lender lost 75 (fair 50); extra 25 via one stale read |
| testFixed | lender lost 50 (fair); CEI removes the inflated read |
| Slither | 9 findings (reentrancy on pool / locked-ether / low-level / immutable), 0 on lender |

## Real world
dForce (Feb 2023, $3.7M) via Curve get_virtual_price read-only reentrancy;
ChainSecurity Curve LP oracle post-mortem.

## Takeaways
CEI (all state before external calls); never trust mid-transaction price reads
(TWAP/guard); audit the readers of your state, not just your state.
