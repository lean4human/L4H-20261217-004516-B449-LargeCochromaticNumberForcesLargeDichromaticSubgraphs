import Mathlib

/-- Some orientation of the graph needs at least `k` colours to avoid
monochromatic directed cycles. A positive-length closed directed walk
exists exactly when a directed cycle exists. -/
private def hasDichromaticNumberAtLeast {V : Type} (G : SimpleGraph V) (k : ℕ) :
    Prop :=
  ∃ D : V → V → Prop,
    (∀ a b : V, (D a b ∨ D b a) ↔ G.Adj a b) ∧
    (∀ a b : V, D a b → ¬ D b a) ∧
    ∀ n : ℕ, n < k →
      ¬ ∃ colour : V → Fin n, ∀ i : Fin n, ∀ v : V,
        ¬ Relation.TransGen
          (fun a b : V => colour a = i ∧ colour b = i ∧ D a b) v v

/-- Each colour class induces a clique or an edgeless graph. -/
private def cochromaticallyColorable {V : Type} (G : SimpleGraph V) (n : ℕ) :
    Prop :=
  ∃ colour : V → Fin n, ∀ i : Fin n,
    (∀ a b : V, colour a = i → colour b = i → a ≠ b → G.Adj a b) ∨
    (∀ a b : V, colour a = i → colour b = i → ¬ G.Adj a b)

def wishpool_target_prop : Prop :=
  ∀ k : ℕ, ∃ m : ℕ, ∀ (V : Type) [Finite V] (G : SimpleGraph V),
    (∀ n : ℕ, n < m → ¬ cochromaticallyColorable G n) →
      ∃ H : G.Subgraph, hasDichromaticNumberAtLeast H.coe k
