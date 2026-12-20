reentrancy-eth -> Pool.remove balance write after call -> TRUE positive on pool
locked-ether -> Attacker receive no withdraw -> attacker code, irrelevant
low-level-calls -> Lender.borrow / Pool.remove / PoolFixed.remove -> info
immutable-states -> refs -> style
9 findings, 0 on the Lender (the victim) -> cross-contract read-only blind spot
