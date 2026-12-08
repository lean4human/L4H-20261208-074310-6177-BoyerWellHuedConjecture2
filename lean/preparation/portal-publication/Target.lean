import Mathlib.Combinatorics.SimpleGraph.Prod

open SimpleGraph

private def InducedColorable {V : Type*} (G : SimpleGraph V) (j : ℕ)
    (S : Finset V) : Prop :=
  ∃ c : V → Fin j, ∀ u ∈ S, ∀ v ∈ S, G.Adj u v → c u ≠ c v

private def MaximalInducedColorable {V : Type*} [DecidableEq V]
    (G : SimpleGraph V) (j : ℕ) (S : Finset V) : Prop :=
  InducedColorable G j S ∧ ∀ x, x ∉ S → ¬ InducedColorable G j (insert x S)

private def WellHued {V : Type*} [DecidableEq V] (G : SimpleGraph V) : Prop :=
  ∀ j : ℕ, 1 ≤ j → ∀ S T : Finset V,
    MaximalInducedColorable G j S → MaximalInducedColorable G j T → S.card = T.card

private def HasSequence {V : Type*} [Fintype V] [DecidableEq V]
    (G : SimpleGraph V) (k : ℕ) : Prop :=
  ∀ j : ℕ, 1 ≤ j → j ≤ k → ∀ S : Finset V,
    MaximalInducedColorable G j S → S.card = j * G.indepNum

private def HasChromaticNumber {V : Type*} (G : SimpleGraph V) (k : ℕ) : Prop :=
  Nonempty (G.Coloring (Fin k)) ∧ ∀ j : ℕ, j < k → ¬ Nonempty (G.Coloring (Fin j))

private def BalancedMultipartiteSpanningSubgraph {V : Type*} [Finite V]
    (G : SimpleGraph V) (k : ℕ) : Prop :=
  ∃ parts : Fin k → Finset V,
    (∀ i, (parts i).card = G.indepNum) ∧
    (∀ i, G.IsIndepSet (parts i : Set V)) ∧
    (∀ i j, i ≠ j → Disjoint (parts i) (parts j)) ∧
    (∀ v, ∃ i, v ∈ parts i)

private def ClosedNeighborhoodComplementCondition {V : Type*} [Finite V]
    (G : SimpleGraph V) : Prop :=
  ∀ u, ¬ ∃ I : Finset V,
    I.card = G.indepNum ∧ G.IsIndepSet (I : Set V) ∧
      ∀ x, x ∈ I → x ≠ u ∧ ¬ G.Adj u x

/-- Boyer, Kuenzel, Lyle and Pellico, arXiv:2506.04993v1, §3, Conjecture 2.
The independence number is arbitrary and positive. -/
def wishpool_target_prop : Prop :=
  ∀ (V : Type) [Fintype V] [DecidableEq V] (G : SimpleGraph V) (k : ℕ),
    0 < k → 0 < G.indepNum →
      (G.Connected ∧ WellHued G ∧ HasSequence G k ∧ HasChromaticNumber G k ↔
        BalancedMultipartiteSpanningSubgraph G k ∧ ClosedNeighborhoodComplementCondition G)
