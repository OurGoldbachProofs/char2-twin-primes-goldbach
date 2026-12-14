import SuperPolyChar2.Part63S94Closed
import SuperPolyChar2.Part64StrongGoldbach

/-! # Top-level results: uniform twin primes and strong binary Goldbach in characteristic two

This module re-exports the unconditional top-level Lean 4.36 theorems proved in
`SuperPolyChar2` (`Part63` and `Part64`) over every fixed finite field `K` of
characteristic two:

1. `uniform_twin_primes_and_equal_degree_goldbach`:
   uniform moving-shift twin-prime existence and Hardy--Littlewood asymptotic
   over all admissible nonzero shifts `h` of degree `< n`.
2. `uniform_strong_binary_goldbach`:
   uniform unequal-degree strong binary Goldbach asymptotic counting
   `(P, Q)` monic irreducible with `deg P = n`, `deg Q = n - 1`, `P + Q = H`.
3. `uniform_strong_binary_goldbach_existence`:
   uniform existence threshold for unequal-degree strong binary Goldbach over every fixed `K`.
4. `strong_goldbach_f2t_endpoint`:
   exact binary strong binary Goldbach existence statement over `ZMod 2[X]`.
-/

namespace Char2TwinPrimesGoldbach

open Polynomial

theorem uniform_twin_primes_and_equal_degree_goldbach
    (K : Type*) [Field K] [Fintype K] [CharP K 2] :
    SuperPolyChar2.Part63.S94Endpoint.EvenMovingPairs K ∧
      SuperPolyChar2.Part63.S94Endpoint.EvenMovingTwinLimit K :=
  SuperPolyChar2.Part63.S94Endpoint.even_moving_pairs_and_density K

theorem uniform_strong_binary_goldbach
    (K : Type*) [Field K] [Fintype K] [CharP K 2] :
    SuperPolyChar2.Part64.UniformLimit K :=
  SuperPolyChar2.Part64.even_strong_goldbach_asymptotic K

theorem uniform_strong_binary_goldbach_existence
    (K : Type*) [Field K] [Fintype K] [CharP K 2] :
    ∃ N : ℕ, 2 ≤ N ∧ ∀ n ≥ N, ∀ H : K[X], SuperPolyChar2.Part64.Admissible n H →
      ∃ P Q : K[X], P.Monic ∧ Q.Monic ∧ Irreducible P ∧ Irreducible Q ∧
        P.natDegree = n ∧ Q.natDegree = n - 1 ∧ H = P + Q :=
  SuperPolyChar2.Part64.eventually_witnesses_of_uniformLimit
    (SuperPolyChar2.Part64.even_strong_goldbach_asymptotic K)

theorem strong_goldbach_f2t_endpoint :
    ∃ N₀ : ℕ, ∀ F : Polynomial (ZMod 2), N₀ ≤ F.natDegree →
      (Polynomial.X ^ 2 + Polynomial.X) ∣ F →
      ∃ P Q : Polynomial (ZMod 2), Irreducible P ∧ Irreducible Q ∧
        P.natDegree = F.natDegree ∧ Q.natDegree < F.natDegree ∧ F = P + Q :=
  strong_goldbach_f2t

end Char2TwinPrimesGoldbach
