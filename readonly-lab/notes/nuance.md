reentrancy in Pool, but money leaves via Lender (reads a view)
single-contract analysis: clean lender + flagged pool -> misses that pool is lender's oracle
read-only reentrancy is cross-contract; victim = whoever reads manipulated state
compile lesson: Lender has payable receive -> cast needs payable(l)
