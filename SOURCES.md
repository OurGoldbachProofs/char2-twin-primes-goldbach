# Sources and Provenance

This repository is extracted directly from the audited `v1.0.0` release of [`429349613/fq-char2-superpoly-chowla`](https://github.com/429349613/fq-char2-superpoly-chowla), retaining only the 430 `SuperPolyChar2` modules in the transitive import closure of `Part63S94Closed` and `Part64StrongGoldbach`, together with the vendored `lean/vendor/hayes-436` library (`25` Lean files) and the companion manuscript.

| Component | Repository / Identifier | Pinned Commit / Release | License |
| --- | --- | --- | --- |
| Upstream Part III (`SuperPolyChar2`) | `https://github.com/429349613/fq-char2-superpoly-chowla` (Concept DOI `10.5281/zenodo.25012626`) | Release `v1.0.0` (`8002898`), Lean commit `a30479067bcb4ef9df61cb7a8c37719f30346801` | MIT |
| Upstream Part I (`Char2Chowla`) | `https://github.com/CappuChira/fq-char2-full-chowla-collapse` | `14025b636c5397ba9719350473e1b0e2361b17de` | MIT |
| Vendored Hayes character port | `https://github.com/ryzfsu/hayes-characters-square-root-bound` (`lean/vendor/hayes-436/`) | `41ed23dbe570583c4152585598e7f11bce595778` | Apache-2.0 |
| Mathlib4 | `https://github.com/leanprover-community/mathlib4` | `fc4f59e577feb1a4956671bc04ac18aaaf8cd842` | Apache-2.0 |
| Lean toolchain | `leanprover/lean4:v4.36.0` | `v4.36.0` | Apache-2.0 |
