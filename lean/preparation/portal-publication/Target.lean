import Mathlib

-- Lemma 2 (note.tex): for U, V ∈ ℂ^{m×k},
-- |det(U*V)|^2 ≤ det(U*U) det(V*V).
-- The Gram determinants det(U*U), det(V*V) are real and nonnegative; we use
-- their real parts.
def wishpool_target_prop : Prop :=
  ∀ (m k : ℕ) (U V : Matrix (Fin m) (Fin k) ℂ),
    ‖(U.conjTranspose * V).det‖ ^ 2 ≤
      ((U.conjTranspose * U).det).re * ((V.conjTranspose * V).det).re
