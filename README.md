# Goldston–Yang, *The average number of Goldbach representations* (arXiv:1601.06902), Theorem 2

This unit ports the conditional formalization in **`sthubbar/goldbach-lean`** (entry
`entries/goldstonyang2016`, author **Steve Hubbard**, Apache-2.0) to an unconditional Lean 4
theorem. The vendored proof modules are under `ClaimProof/LeanLab/`, with the upstream licence
and notice in `ClaimProof/LICENSE-goldbach-lean` and `ClaimProof/NOTICE-goldbach-lean`.

The paper's Theorem 2 (eq. 2.2) states, assuming the Riemann hypothesis, that for `N ≥ 2`

`Σ_{n ≤ N} (1 − n/N) G(n) = N²/6 − 2 Σ_ρ N^{ρ+1}/(ρ(ρ+1)(ρ+2)) + O(N)`,

where `G(n) = Σ_{m₁+m₂=n} Λ(m₁)Λ(m₂)` is the Goldbach representation sum and `ρ` runs over the
nontrivial zeros of `ζ`, counted with multiplicity by `analyticOrderNatAt`. `Claim.lean` states
this theorem without the RH hypothesis, along with the unconditional absolute convergence of
the zero sum (`gy_zeroSum_summable`).

## How the hypothesis is discharged

The ported theorem `LeanLab.GoldbachAverage.gy_theorem2_of_RH` takes Mathlib's
`RiemannHypothesis` as an explicit hypothesis (upstream it was `gy_theorem2_proved`). The
unconditional theorem `gy_theorem2_proved` in `ClaimProof/LeanLab/GoldbachAverage/GYTheorem2RH.lean`
applies it to the proven theorem
`OAI.NumberTheory.ExtendedRiemannHypothesis.riemannHypothesis : RiemannHypothesis`
from `OAI.NumberTheory.ExtendedRiemannHypothesis.Main`. No conditional hypothesis or extra
axiom remains; the proof depends only on `propext`, `Classical.choice`, and `Quot.sound`.
The vendored modules were adapted from Mathlib v4.35.0-rc3 to v4.36.0 (antidiagonal API,
`integral_finsetSum`, restored `Mathlib.Tactic.LinearCombinationPrime`, and a few lemma
signature changes).

## Provenance

The conditional argument is ported from https://github.com/sthubbar/goldbach-lean at commit ba968b41ab990409ba9737ca15b0e4f23d0dd593. The Lean files of the entry entries/goldstonyang2016 (author Steve Hubbard, Apache-2.0; its PORTING.md says AI agents wrote most of them). The copied NOTICE matches this commit. Ignoring module headers, imports and blank lines, 54 of the 65 vendored Lean files are identical to it. The other 11 differ by small changes for Mathlib v4.36.0, a restored copy of Mathlib's linear_combination' tactic file, the removal of two example `axiom` lines from the documentation comment of a tactic support file, and, in GYTheorem2RH.lean, the renaming of the conditional theorem to gy_theorem2_of_RH and a new theorem that applies it to the proof of RH in markprizmic1-source/artin-lean. The 16 files under PNTPort/StrongPNT come, through that repository, from AlexKontorovich/PrimeNumberTheoremAnd (commit c39a751132c88b6e8080b74c74023fd95b3d8be0, Apache-2.0). Its licence and notices are in `ClaimProof/`.
