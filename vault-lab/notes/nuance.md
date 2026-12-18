first version: internal totalAssets accounting -> donation ignored -> attack FAILED (test caught it)
real ERC4626: totalAssets = token balance -> donation inflates -> attack works
internal accounting accidentally immune to donation-inflation; balance-based (standard) is not
lesson: the failing test WAS the teaching moment
