import Mathlib

/- The rank and count definitions follow TrureTuring's
   D5/S3/Combinatorics/Graph/CyclicStableMarriageBlockingBound.lean
   at 1161e97e2525bf5f234321685d4420c8c52f30a4. -/

def IshidaCyclicBlocking.rM {n : ℕ} (g h : Fin n) : ℤ :=
  ((h.val : ℤ) - g.val) % (n : ℤ) + 1

def IshidaCyclicBlocking.rW {n : ℕ} (h g : Fin n) : ℤ :=
  (n : ℤ) - ((h.val : ℤ) - g.val) % (n : ℤ)

def IshidaCyclicBlocking.blocks {n : ℕ} (μ : Equiv.Perm (Fin n)) (g h : Fin n) : Prop :=
  IshidaCyclicBlocking.rM g h < IshidaCyclicBlocking.rM g (μ g) ∧
    IshidaCyclicBlocking.rW h g < IshidaCyclicBlocking.rW h (μ.symm h)

noncomputable def IshidaCyclicBlocking.B {n : ℕ} (μ : Equiv.Perm (Fin n)) : ℕ := by
  classical
  exact (Finset.univ.filter (fun gh : Fin n × Fin n => IshidaCyclicBlocking.blocks μ gh.1 gh.2)).card

/-- The arc-lemma upper bound in arXiv:2609.17418v1, §7.1 and §8. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 1 ≤ n → ∀ μ : Equiv.Perm (Fin n), IshidaCyclicBlocking.B μ ≤ (n - 1)^2 / 4
