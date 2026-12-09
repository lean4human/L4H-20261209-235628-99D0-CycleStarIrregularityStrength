import Mathlib.Combinatorics.SimpleGraph.Basic

/-- The source's vertex k-labeling; repeated vertex labels are allowed. -/
def CycleStarIrregularityTarget.IsKLabeling {V : Type} (K : ℕ) (φ : V → ℕ) : Prop :=
  ∀ x : V, 1 ≤ φ x ∧ φ x ≤ K

/-- The source's weight of the edge uv. -/
def CycleStarIrregularityTarget.edgeWeight {V : Type} (φ : V → ℕ) (u v : V) : ℕ :=
  φ u + φ v

/-- Equal weights imply equality of unordered edges. -/
def CycleStarIrregularityTarget.IsEdgeIrregularLabeling {V : Type} (G : SimpleGraph V) (K : ℕ)
    (φ : V → ℕ) : Prop :=
  CycleStarIrregularityTarget.IsKLabeling K φ ∧
    ∀ (u v x y : V), G.Adj u v → G.Adj x y →
      CycleStarIrregularityTarget.edgeWeight φ u v = CycleStarIrregularityTarget.edgeWeight φ x y → s(u, v) = s(x, y)

/-- The literal assertion es(G) = K, including existence of a feasible labeling. -/
def CycleStarIrregularityTarget.IsEdgeIrregularityStrength {V : Type} (G : SimpleGraph V) (K : ℕ) : Prop :=
  IsLeast {L : ℕ | 1 ≤ L ∧ ∃ φ : V → ℕ, CycleStarIrregularityTarget.IsEdgeIrregularLabeling G L φ} K

/-- CS_{k,n-k}, with precisely the vertex indices and edge ranges of Section 1.
`SimpleGraph.fromRel` makes the displayed edge relation undirected and loopless. -/
def CycleStarIrregularityTarget.cycleStar (k n : ℕ) : SimpleGraph (Fin n) :=
  SimpleGraph.fromRel (fun a b : Fin n =>
    (a.val = 0 ∧
      ((1 ≤ b.val ∧ b.val ≤ n - k) ∨ b.val = n - k + 1 ∨ b.val = n - 1)) ∨
    (n - k + 1 ≤ a.val ∧ a.val ≤ n - 2 ∧ b.val = a.val + 1))

/-- Conjecture 3.1, with both source ranges and every parameter quantified.
For natural n, (n + 2) / 2 is exactly ceil((n + 1) / 2). -/
def wishpool_target_prop : Prop :=
  ∀ (k : ℕ) (n : ℕ), 8 ≤ k → 1 ≤ n - k →
    ((k + 1 ≤ n ∧ n ≤ 2 * k - 4 →
        CycleStarIrregularityTarget.IsEdgeIrregularityStrength (CycleStarIrregularityTarget.cycleStar k n) ((n + 2) / 2)) ∧
      (2 * k - 3 ≤ n →
        CycleStarIrregularityTarget.IsEdgeIrregularityStrength (CycleStarIrregularityTarget.cycleStar k n) (n - k + 2)))
