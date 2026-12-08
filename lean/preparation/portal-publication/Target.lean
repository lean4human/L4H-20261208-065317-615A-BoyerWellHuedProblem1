import Mathlib.Combinatorics.SimpleGraph.Coloring.Vertex
import Mathlib.Combinatorics.SimpleGraph.Matching

/-- The specified sequence, with one term per positive color count up to
the chromatic number. Each test for colorability is on the induced graph. -/
def BoyerProblemOne.HasSequence {V : Type} [Fintype V] (G : SimpleGraph V) (k : ℕ) : Prop :=
  G.chromaticNumber = (↑(Fintype.card V - k) : ℕ∞) ∧
    ∀ j : ℕ, 1 ≤ j → j ≤ Fintype.card V - k → ∀ S : Set V,
      Maximal (fun T => (G.induce T).Colorable j) S →
        S.ncard = if j ≤ k then 2 * j else j + k

/-- A split of the vertices into a set of size k and an independent side,
with a cross matching to each k-element subset of the independent side. -/
def BoyerProblemOne.HasHallPartition {V : Type} (H : SimpleGraph V) (k : ℕ) : Prop :=
  ∃ A : Set V, A.ncard = k ∧ H.IsIndepSet Aᶜ ∧
    ∀ Y : Set V, Y ⊆ Aᶜ → Y.ncard = k →
      ∃ M : H.Subgraph, M.IsMatching ∧ M.verts = A ∪ Y ∧
        ∀ ⦃x y : V⦄, M.Adj x y → (x ∈ A ↔ y ∈ Y)

/-- A structural characterization for Problem 1 of arXiv:2506.04993v1. -/
def wishpool_target_prop : Prop :=
  ∀ (V : Type) [Fintype V] (G : SimpleGraph V) (k : ℕ),
    G.Connected → 2 * k + 1 < Fintype.card V → Fintype.card V < 3 * k →
      (BoyerProblemOne.HasSequence G k ↔
        Gᶜ.CliqueFree 3 ∧ BoyerProblemOne.HasHallPartition Gᶜ k)
