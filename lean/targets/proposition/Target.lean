import Mathlib.Combinatorics.SimpleGraph.Clique
import Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected
import Mathlib.Analysis.Complex.Polynomial.Basic

open Polynomial

/-- The coefficient of degree j counts the j-cliques of G, including the empty clique. -/
noncomputable def faalCliquePolynomial {V : Type} [Fintype V] [DecidableEq V]
    (G : SimpleGraph V) [DecidableRel G.Adj] : ℤ[X] :=
  ∑ j ∈ Finset.range (Fintype.card V + 1), C ((G.cliqueFinset j).card : ℤ) * X ^ j

/-- Each edge belongs to at most two triangles. -/
def FaalFlat {V : Type} [Fintype V] [DecidableEq V]
    (G : SimpleGraph V) [DecidableRel G.Adj] : Prop :=
  ∀ u v, G.Adj u v → (Finset.univ.filter fun w => G.Adj u w ∧ G.Adj v w).card ≤ 2

/-- Every triangle lies in a four-vertex clique. -/
def FaalNoIsolatedTriangle {V : Type} (G : SimpleGraph V) : Prop :=
  ∀ u v w, G.Adj u v → G.Adj v w → G.Adj u w →
    ∃ x, G.Adj u x ∧ G.Adj v x ∧ G.Adj w x

/-- Connectivity before and after any single vertex deletion. -/
def FaalBiconnected {V : Type} (G : SimpleGraph V) : Prop :=
  G.Connected ∧ ∀ v, (G.induce {v}ᶜ).Connected

/-- Teimoori Faal, Conjecture 1, arXiv:2112.09721v1, p. 6. -/
def wishpool_target_prop : Prop :=
  ∀ (V : Type) [Fintype V] [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj],
    3 ≤ Fintype.card V →
    FaalBiconnected G →
    G.CliqueFree 5 → FaalFlat G → FaalNoIsolatedTriangle G →
      (∀ z : ℂ, aeval z (faalCliquePolynomial G) = 0 → z.im = 0) ∧
        (faalCliquePolynomial G).rootMultiplicity (-1) = 2
