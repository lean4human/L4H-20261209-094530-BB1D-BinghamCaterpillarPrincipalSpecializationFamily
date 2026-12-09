import Mathlib.Combinatorics.SimpleGraph.Coloring.Vertex
import Mathlib.Algebra.Polynomial.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Fintype.Sigma
import Mathlib.Data.PNat.Basic

open scoped BigOperators

abbrev BinghamRemark311.Parts (l : ℕ) := Fin l → ℕ+

/-- The vertex (i, 0) is on the spine. The other vertices in block i are its leaves. -/
abbrev BinghamRemark311.Vertex {l : ℕ} (a : BinghamRemark311.Parts l) :=
  (i : Fin l) × Fin (a i).val

/-- The edge list in Definition 2.1 before symmetrizing. -/
def BinghamRemark311.edgeRel {l : ℕ} (a : BinghamRemark311.Parts l)
    (u v : BinghamRemark311.Vertex a) : Prop :=
  (u.1 = v.1 ∧ u.2.val = 0 ∧ v.2.val ≠ 0) ∨
  (u.2.val = 0 ∧ v.2.val = 0 ∧ u.1.val + 1 = v.1.val)

def BinghamRemark311.caterpillar {l : ℕ} (a : BinghamRemark311.Parts l) :
    SimpleGraph (BinghamRemark311.Vertex a) :=
  SimpleGraph.fromRel (BinghamRemark311.edgeRel a)

/-- The ordinary principal specialization in equation (2.1). -/
noncomputable def BinghamRemark311.ps {V : Type*} [Fintype V] (G : SimpleGraph V) (k : ℕ) :
    Polynomial ℤ :=
  ∑ c : G.Coloring (Fin k), Polynomial.X ^ (∑ v : V, (c v).val)

def BinghamRemark311.alpha (j : ℕ+) : BinghamRemark311.Parts 5 :=
  fun i => if i.val = 0 then 5 else if i.val = 1 then j else
    if i.val = 2 then j else if i.val = 3 then 4 else 3

def BinghamRemark311.beta (j : ℕ+) : BinghamRemark311.Parts 5 :=
  fun i => if i.val = 0 then 4 else if i.val = 1 then j else
    if i.val = 2 then j else if i.val = 3 then 5 else 3

open BinghamRemark311

/-- Bingham et al., arXiv:2610.31785v1, Remark 3.11, first question (p. 9). -/
def wishpool_target_prop : Prop :=
  ∀ j : ℕ+,
    ps (caterpillar (alpha j)) 2 ≠ ps (caterpillar (beta j)) 2 ∧
    ps (caterpillar (alpha j)) 3 = ps (caterpillar (beta j)) 3
