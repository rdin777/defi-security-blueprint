The DAO (2016):  ~3.6M ETH -> hard fork, split ETH/ETC
Rari/Fei (2022): ~$80M, cross-contract reentrancy through CEther.borrow -> exitMarket
Lesson: Using `nonReentrant` on a single function does not protect a neighboring contract.

