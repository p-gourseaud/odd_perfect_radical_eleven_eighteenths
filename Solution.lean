module

public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Data.Nat.Factors
public import Mathlib.Data.Nat.PrimeFin
public import Mathlib.NumberTheory.Divisors
import Strategy.Proofs.RadicalRegimeOchemMaster

/-!
# Solution — Elementary 11/18 Radical Bounds & Ochem–Rao Amplifications for Odd Perfect Numbers

Discharges all eight theorems of `Challenge.lean` using only standard axioms
`[propext, Quot.sound, Classical.choice]`, zero `sorry`, zero global axioms, and zero Pocklington
certificates in the five `11/18` modules.
-/

public section

theorem odd_perfect_radical_pow_eighteen_lt_pow_eleven
    (n : ℕ) (hodd : Odd n) (hperf : Nat.Perfect n) :
    (∏ p ∈ n.primeFactors, p) ^ 18 < n ^ 11 :=
  Strategy.Proofs.odd_perfect_radical_pow_eighteen_lt_pow_eleven n hodd hperf

theorem odd_perfect_radical_pow_eighteen_tight
    (n : ℕ) (hodd : Odd n) (hperf : Nat.Perfect n) :
    10 ^ 11 * (∏ p ∈ n.primeFactors, p) ^ 18 < n ^ 11 ∧
    2 ^ 37 * (∏ p ∈ n.primeFactors, p) ^ 18 < n ^ 11 :=
  Strategy.Proofs.odd_perfect_radical_pow_eighteen_tight n hodd hperf

theorem odd_perfect_radical_pow_thirteen_ochem_blast
    (n : ℕ) (hodd : Odd n) (hperf : Nat.Perfect n) :
    2 ^ 30 * (∏ p ∈ n.primeFactors, p) ^ 13 < n ^ 8 ∧
    10 ^ 9 * (∏ p ∈ n.primeFactors, p) ^ 13 < n ^ 8 :=
  Strategy.Proofs.odd_perfect_radical_pow_thirteen_ochem_blast n hodd hperf

theorem odd_perfect_radical_pow_eight_ochem_blast
    (n : ℕ) (hodd : Odd n) (hperf : Nat.Perfect n) :
    2 ^ 23 * (∏ p ∈ n.primeFactors, p) ^ 8 < n ^ 5 ∧
    8000000 * (∏ p ∈ n.primeFactors, p) ^ 8 < n ^ 5 :=
  Strategy.Proofs.odd_perfect_radical_pow_eight_ochem_blast n hodd hperf

theorem odd_perfect_radical_of_ochem_rao_1500_only
    (n : ℕ) (hodd : Odd n) (hperf : Nat.Perfect n) (hn : 10 ^ 1500 ≤ n) :
    10 ^ 91 * (∏ p ∈ n.primeFactors, p) ^ 13 < n ^ 8 ∧
    2 ^ 303 * (∏ p ∈ n.primeFactors, p) ^ 13 < n ^ 8 ∧
    10 ^ 171 * (∏ p ∈ n.primeFactors, p) ^ 8 < n ^ 5 ∧
    2 ^ 569 * (∏ p ∈ n.primeFactors, p) ^ 8 < n ^ 5 :=
  Strategy.Proofs.odd_perfect_radical_of_ochem_rao_1500_only n hodd hperf hn

theorem odd_perfect_radical_of_ochem_rao_2012_2014
    (n : ℕ) (hodd : Odd n) (hperf : Nat.Perfect n)
    (hn : 10 ^ 1500 < n) (hΩ : 2 * n.primeFactors.card + 51 ≤ n.primeFactorsList.length) :
    (10 ^ 127 * (∏ p ∈ n.primeFactors, p) ^ 18 < n ^ 11 ∧
      2 ^ 422 * (∏ p ∈ n.primeFactors, p) ^ 18 < n ^ 11) ∧
    (10 ^ 175 * (∏ p ∈ n.primeFactors, p) ^ 13 < n ^ 8 ∧
      2 ^ 582 * (∏ p ∈ n.primeFactors, p) ^ 13 < n ^ 8) ∧
    (10 ^ 223 * (∏ p ∈ n.primeFactors, p) ^ 8 < n ^ 5 ∧
      2 ^ 741 * (∏ p ∈ n.primeFactors, p) ^ 8 < n ^ 5) :=
  Strategy.Proofs.odd_perfect_radical_of_ochem_rao_2012_2014_pointwise n hodd hperf hn hΩ

theorem odd_perfect_radical_of_ochem_rao_updated
    (n : ℕ) (hodd : Odd n) (hperf : Nat.Perfect n)
    (hn : 10 ^ 2200 < n) (hΩ : 2 * n.primeFactors.card + 55 ≤ n.primeFactorsList.length) :
    (10 ^ 136 * (∏ p ∈ n.primeFactors, p) ^ 18 < n ^ 11 ∧
      2 ^ 454 * (∏ p ∈ n.primeFactors, p) ^ 18 < n ^ 11) ∧
    (10 ^ 221 * (∏ p ∈ n.primeFactors, p) ^ 13 < n ^ 8 ∧
      2 ^ 734 * (∏ p ∈ n.primeFactors, p) ^ 13 < n ^ 8) ∧
    (10 ^ 305 * (∏ p ∈ n.primeFactors, p) ^ 8 < n ^ 5 ∧
      2 ^ 1014 * (∏ p ∈ n.primeFactors, p) ^ 8 < n ^ 5) :=
  Strategy.Proofs.odd_perfect_radical_of_ochem_rao_updated_pointwise n hodd hperf hn hΩ

theorem descartesSpoof_eleven_eighteenths_filter :
    let N : ℕ := 198585576189
    let F : ℕ := 22021 * 3003
    let R : ℕ := ∏ p ∈ N.primeFactors, p
    (R = 3480477 ∧ ¬ Nat.Prime 22021) ∧
    (10 ^ 16 * N ^ 11 < F ^ 18) ∧
    (R ^ 18 < N ^ 11 ∧
      29653 * N ^ 11 < 10 ^ 11 * R ^ 18 ∧
      40755 * N ^ 11 < 2 ^ 37 * R ^ 18 ∧
      4882 * N ^ 8 < 2 ^ 30 * R ^ 13 ∧
      584 * N ^ 5 < 2 ^ 23 * R ^ 8) := by
  have h := Strategy.Proofs.descartesSpoof_eleven_eighteenths_filter
  have hN : (Assumptions.spoofValue Assumptions.descartesSpoof).natAbs = 198585576189 := h.1.1
  have hrad : (∏ p ∈ (198585576189 : ℕ).primeFactors, p) = 3480477 := by
    have := h.1.2
    rwa [hN] at this
  have hnotp : ¬ Nat.Prime 22021 := by
    intro hp
    have hd : 19 ∣ 22021 := by decide
    rcases (Nat.dvd_prime hp).mp hd with h1 | h2 <;> omega
  refine ⟨⟨hrad, hnotp⟩, ?_, ?_⟩
  · simpa only [hN] using h.2.1
  · simpa only [hN, Assumptions.radical] using h.2.2

end
