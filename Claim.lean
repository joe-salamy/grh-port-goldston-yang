module

public import Mathlib

@[expose] public section

/-! Statement of record (Palomar's Challenge): Goldston-Yang, *The average number of Goldbach
representations* (arXiv:1601.06902), Theorem 2, WITHOUT its Riemann hypothesis hypothesis.
Mathlib imports only; theorems end in `:= by sorry`. -/

open Finset
open scoped ArithmeticFunction.vonMangoldt

noncomputable section
namespace LeanLab.GoldbachAverage

/-- `G(n) = ∑_{m₁ + m₂ = n} Λ(m₁) Λ(m₂)`; `Λ 0 = 0`, so the ends of the antidiagonal add 0. -/
def G (n : ℕ) : ℝ := ∑ p ∈ Finset.HasAntidiagonal.antidiagonal n, Λ p.1 * Λ p.2

/-- Nontrivial zeros of ζ: zeros in the open critical strip. -/
def NontrivialZero : Type := {ρ : ℂ // riemannZeta ρ = 0 ∧ 0 < ρ.re ∧ ρ.re < 1}

/-- `Σ_ρ m(ρ) f(ρ)` over nontrivial zeros with multiplicity `m(ρ)`. -/
def zeroSum (f : ℂ → ℂ) : ℂ :=
  ∑' ρ : NontrivialZero, (analyticOrderNatAt riemannZeta ρ.1 : ℂ) * f ρ.1

/-- The zero sum of Goldston-Yang Theorem 2 converges absolutely, for every `N ≥ 1`. -/
theorem gy_zeroSum_summable (N : ℕ) (hN : 1 ≤ N) :
    Summable (fun ρ : NontrivialZero => (analyticOrderNatAt riemannZeta ρ.1 : ℂ) *
      ((N : ℂ) ^ (ρ.1 + 1) / (ρ.1 * (ρ.1 + 1) * (ρ.1 + 2)))) := by
  sorry

/-- **Goldston-Yang 2017, Theorem 2** (RH removed): for `N ≥ 2`,
`Σ_{n ≤ N} (1 − n/N) G(n) = N²/6 − 2 Σ_ρ N^{ρ+1}/(ρ(ρ+1)(ρ+2)) + O(N)`. -/
theorem gy_theorem2_proved : ∃ K : ℝ, ∀ N : ℕ, 2 ≤ N →
    ‖((∑ n ∈ range (N + 1), (1 - (n : ℝ) / N) * G n : ℝ) : ℂ) - (N : ℂ) ^ 2 / 6
      + 2 * zeroSum (fun ρ => (N : ℂ) ^ (ρ + 1) / (ρ * (ρ + 1) * (ρ + 2)))‖ ≤ K * N := by
  sorry

end LeanLab.GoldbachAverage
