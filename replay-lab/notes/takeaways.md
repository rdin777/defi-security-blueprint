1. Bind chainId + verifyingContract in the EIP-712 domain
2. Track used signatures per contract (nonce / used-hash)
3. Treat signatures as scoped, never as bearer tokens
4. PoC: github.com/rdin777/defi-security-blueprint (replay-lab)
