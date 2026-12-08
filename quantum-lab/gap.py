#!/usr/bin/env python3
"""Quantum resource gap: what breaking secp256k1 needs vs what's built."""
ESTIMATES = [("2017 early estimate",2330),("2026 Google (Toffoli-opt)",1200),("2026 Chinese team (record)",835)]
RATIOS = [("surface code (typical)",1000),("color code (Quantinuum)",23)]
BUILT_LOGICAL, BUILT_PHYSICAL = 110, 2514   # best QEC demo, Nov 2026

need = min(q for _,q in ESTIMATES)
print("=== NEED (logical qubits, Shor on secp256k1) ===")
for n,q in ESTIMATES: print(f"  {n:<32}{q:>6}")
print(f"\n  best-case need: {need} logical")
print("\n=== PHYSICAL NEEDED (need x ratio) ===")
for n,r in RATIOS: print(f"  {n:<32}{need*r:>10,}")
print("\n=== BUILT (best QEC demo, Nov 2026) ===")
print(f"  logical: {BUILT_LOGICAL}   physical: {BUILT_PHYSICAL:,}")
print("\n=== THE GAP ===")
print(f"  logical gap: {need/BUILT_LOGICAL:.1f}x")
for n,r in RATIOS: print(f"  physical gap ({n}): {need*r/BUILT_PHYSICAL:.0f}x")
print("\n  => No machine today is close. Risk = TIMELINE, not a break.")
