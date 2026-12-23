# Elementary 11/18 Radical Bounds and Ochem–Rao Amplifications for Odd Perfect Numbers

[![CI](https://github.com/p-gourseaud/odd_perfect_radical_eleven_eighteenths/actions/workflows/ci.yml/badge.svg)](https://github.com/p-gourseaud/odd_perfect_radical_eleven_eighteenths/actions/workflows/ci.yml)
[![Lean 4](https://img.shields.io/badge/Lean_4-v4.37.0-3B82F6)](lean-toolchain)
[![License: Apache-2.0](https://img.shields.io/badge/License-Apache--2.0-2EA44F)](LICENSE)

Standalone Lean 4 (`v4.37.0`) + Mathlib formalization strictly for **odd perfect numbers**, breaking unconditionally through both the $5/8 = 0.625$ (`PALOMAR-2026-12-22-000137`) and $8/13 \approx 0.61538$ barriers down to exponent **$11/18 \approx 0.61111$**, sharpening explicit constants unconditionally ($2^{37}$ at $11/18$, $2^{30}$ at $8/13$, $2^{23}$ at $5/8$), and establishing pointwise parametric amplifications under Ochem–Rao's published and updated bounds (up to $2^{741}$ and $2^{1014}$ at $5/8$, with zero global axioms). Prepared for `lake comparator` verification and registration on [Palomar](https://palomar-registry.org/) ([submission form](https://submit.palomar-registry.org/)).

This proof first appeared in the author's parent Lean 4 repository [`p-gourseaud/perfect-number`](https://github.com/p-gourseaud/perfect-number) (commit `27acf49369fd7317bb587b58a4a24f08b0786d2e`, archived at Zenodo DOI [`10.5281/zenodo.25443766`](https://doi.org/10.5281/zenodo.25443766)). The present repository extracts only its minimal 52-module unconditional dependency closure for standalone `lake comparator` verification.

## Main Statements (`Challenge.lean` — Zero Custom Definitions)

All eight statements in [`Challenge.lean`](Challenge.lean) use exclusively standard Mathlib definitions (`Nat.Perfect`, `Odd`, `Nat.primeFactors`, `Finset.prod`, `Finset.card`, `Nat.primeFactorsList`, `List.length`, `Nat.Prime`), where $\operatorname{rad}(n) = \prod_{p \in n.\mathrm{primeFactors}} p$, $\omega(n) = n.\mathrm{primeFactors.card}$, and $\Omega(n) = n.\mathrm{primeFactorsList.length}$:

1. **Unconditional $11/18$ bound (zero $n \ge 10^{17}$ dependence)** (`odd_perfect_radical_pow_eighteen_lt_pow_eleven`):
   $$\forall n \in \mathbb{N},\quad \mathrm{Odd}(n) \implies \mathrm{Perfect}(n) \implies \operatorname{rad}(n)^{18} < n^{11}.$$
2. **Tight unconditional $11/18$ bound** (`odd_perfect_radical_pow_eighteen_tight`):
   $$10^{11}\,\operatorname{rad}(n)^{18} < n^{11} \quad\text{and}\quad 2^{37}\,\operatorname{rad}(n)^{18} < n^{11}$$
   (strictly improving Bradley Arthur Taylor's Dec. 2026 asymptotic $73/122$ bound with constant $2^{100049}$ throughout $n < 2^{451349/7} \approx 10^{19409.94}$).
3. **Upgraded unconditional $8/13$ constant ($512\times$ over $2^{21}$)** (`odd_perfect_radical_pow_thirteen_ochem_blast`):
   $$2^{30}\,\operatorname{rad}(n)^{13} < n^8 \quad\text{and}\quad 10^9\,\operatorname{rad}(n)^{13} < n^8.$$
4. **Upgraded unconditional $5/8$ constant ($4\times$ over $2^{21}$)** (`odd_perfect_radical_pow_eight_ochem_blast`):
   $$2^{23}\,\operatorname{rad}(n)^8 < n^5 \quad\text{and}\quad 8{,}000{,}000\,\operatorname{rad}(n)^8 < n^5.$$
5. **Pointwise Ochem–Rao 2012 amplification ($10^{1500} \le n$ alone)** (`odd_perfect_radical_of_ochem_rao_1500_only`):
   $$10^{91}/2^{303}\,\operatorname{rad}(n)^{13} < n^8 \quad\text{and}\quad 10^{171}/2^{569}\,\operatorname{rad}(n)^8 < n^5.$$
6. **Pointwise Ochem–Rao *Math. Comp.* 2012 + 2014a amplification ($n > 10^{1500}$, $\Omega(n) \ge 2\omega(n) + 51$)** (`odd_perfect_radical_of_ochem_rao_2012_2014`):
   $$10^{127}/2^{422}\;(11/18), \qquad 10^{175}/2^{582}\;(8/13), \qquad 10^{223}/2^{741}\;(5/8).$$
7. **Pointwise Ochem–Rao updated amplification ($n > 10^{2200}$, $\Omega(n) \ge 2\omega(n) + 55$)** (`odd_perfect_radical_of_ochem_rao_updated`):
   $$10^{136}/2^{454}\;(11/18), \qquad 10^{221}/2^{734}\;(8/13), \qquad 10^{305}/2^{1014}\;(5/8).$$
8. **Descartes odd-spoof anti-spoof filter** (`descartesSpoof_eleven_eighteenths_filter`):
   Certifies $\operatorname{rad}(198{,}585{,}576{,}189) = 3{,}480{,}477$, $\neg\,\mathrm{Prime}(22{,}021)$, $10^{16} N^{11} < F^{18}$, and strict rejection of $10^{11}$, $2^{37}$, $2^{30}$, and $2^{23}$ by $\operatorname{rad}(N)$.

## Proof-Mechanism Transparency

- **Standard axioms only:** `[propext, Quot.sound, Classical.choice]`, zero `sorry`, zero `axiom`, zero `native_decide`, zero `unsafe`.
- **Zero Pocklington certificates in all five new $11/18$ modules** (`RadicalRegimeOchemCore`, `RadicalRegimeSubThreeFifthsOuter`, `RadicalRegimeInnerC1`, `RadicalRegimeInnerC2`, `RadicalRegimeOchemMaster`).
- **Kernel-verified zero dependence on $n \ge 10^{17}$** for `odd_perfect_radical_pow_eighteen_lt_pow_eleven`, `odd_perfect_radical_of_ochem_rao_2012_2014`, and `odd_perfect_radical_of_ochem_rao_updated`.
- Upstream supporting modules (`OmegaSix*`, `EvenExponentsTight`, `RadicalRegimeCore`) retain kernel-checked `decide` tables for Kühnel's $\omega(n) \ge 6$, Brauer/Hagis–McDaniel, and $n \ge 10^{17}$.

## Local Verification

```bash
python3 scripts/check-lean-sources.py
ruby scripts/validate-formalization.rb
lake exe cache get
lake build Challenge Solution
./scripts/verify-comparator.sh
```

## AI Assistance Disclosure & License

Developed by **Pierre Gourseaud** (ORCID [`0009-0007-6909-4737`](https://orcid.org/0009-0007-6909-4737)) with substantial AI assistance (Gemini 4 via Antigravity CLI) under deterministic Lean `v4.37.0` kernel gating and `lake comparator` verification. Licensed under [Apache-2.0](LICENSE).
