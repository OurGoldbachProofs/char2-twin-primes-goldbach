# Repository Maintenance Guidelines

This repository follows the [OurGoldbachProofs math-repository-standard](https://github.com/OurGoldbachProofs/math-repository-standard).

## Scope and boundaries

- This repository is a minimal transitive extraction of the unconditional Lean 4.36 proofs of uniform moving-shift twin primes (`Part63`) and uniform unequal-degree strong binary Goldbach (`Part64`) over fixed finite fields of characteristic two from upstream [`429349613/fq-char2-superpoly-chowla`](https://github.com/429349613/fq-char2-superpoly-chowla) (`v1.0.0`, Lean verification commit `a304790`).
- Preserve existing proofs, third-party notices (`THIRD_PARTY_NOTICES.md`, `LICENSES/Apache-2.0.txt`, `lean/vendor/hayes-436/LICENSE`), the MIT license (`LICENSE`), and existing paper authorship (`Changlong Du`).
- Keep `README.md` and release notes strictly factual: state exact quantifiers, scope boundaries (characteristic two vs. open odd-characteristic compact box, qualitative limit and non-effective threshold), and exact reproduced build/axiom outputs.
- Before any update to `Results.lean`, `Audit.lean`, or `lean/`, run `lake --wfail build Results Audit` and `lake env lean Audit.lean` and update `verification.json` and `SHA256SUMS`.
