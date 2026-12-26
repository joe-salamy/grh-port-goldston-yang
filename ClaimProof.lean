module

public import Mathlib
public import OAI.NumberTheory.ExtendedRiemannHypothesis.Main
public import ClaimProof.LeanLab.GoldbachAverage.GYTheorem2RH

@[expose] public section

/-! Proofs: the same declarations as Claim.lean (same names, same types), proved.
Ported from `sthubbar/goldbach-lean` (Apache-2.0, author Steve Hubbard); the upstream RH
hypothesis is discharged by `OAI.NumberTheory.ExtendedRiemannHypothesis.riemannHypothesis`. -/
