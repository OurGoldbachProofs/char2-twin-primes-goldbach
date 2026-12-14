# Credits and Attribution

## Primary author and formalization

- **Changlong Du** (`@429349613`, ORCID `0000-0002-2506-2270`, Independent Researcher):
  - Proof architecture, Gevrey-$G^2$ smooth-collar stratified $L^2$ reduction, characteristic-two compact-box closure (`Part63`), unequal-degree strong binary Goldbach proof and formalization (`Part64`), and bilingual manuscript (`papers/main.pdf`, `papers/main_zh.pdf`).

## Upstream libraries and third-party components

- **Char2Chowla** (`CappuChira/fq-char2-full-chowla-collapse`, pinned commit `14025b636c5397ba9719350473e1b0e2361b17de`, MIT License):
  - Characteristic-two Stickelberger–Pellet–Berlekamp parity identities and Frobenius-split odd-row formulas (`Part27a1`–`Part27a3A`).
- **Hayes characters square-root bound** (`ryzfsu/hayes-characters-square-root-bound`, pinned commit `41ed23dbe570583c4152585598e7f11bce595778`, Apache-2.0 License, author Ruiyi Zhang):
  - Adapted for Lean 4.36 in `lean/vendor/hayes-436/` (`HayesCharacters` and `TowerPort`); see `THIRD_PARTY_NOTICES.md` and `lean/vendor/hayes-436/PORT-NOTICE.md`.
- **Mathlib4** (`leanprover-community/mathlib4`, pinned commit `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`, Apache-2.0 License).

## Tooling disclosure

Interactive large language models, Lean 4.36.0, and Python 3.14 verification scripts assisted with proof exploration, formalization, adversarial checking, and manuscript preparation, as detailed in Section 10.4 of `papers/main.pdf`.
