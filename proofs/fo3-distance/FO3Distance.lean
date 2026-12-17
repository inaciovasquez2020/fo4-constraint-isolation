import Lean

namespace FO4.ConstraintIsolation

/-- All variable identifiers are drawn from exactly three symbols. -/
inductive Formula where
  | equal : Fin 3 → Fin 3 → Formula
  | adjacent : Fin 3 → Fin 3 → Formula
  | disj : Formula → Formula → Formula
  | conj : Formula → Formula → Formula
  | existsVar : Fin 3 → Formula → Formula
  | forallVar : Fin 3 → Formula → Formula

def setVar {V : Type} (ρ : Fin 3 → V) (i : Fin 3) (x : V) :
    Fin 3 → V := fun j => if j = i then x else ρ j

def Holds {V : Type} (E : V → V → Prop) (ρ : Fin 3 → V) : Formula → Prop
  | .equal a b => ρ a = ρ b
  | .adjacent a b => E (ρ a) (ρ b)
  | .disj f g => Holds E ρ f ∨ Holds E ρ g
  | .conj f g => Holds E ρ f ∧ Holds E ρ g
  | .existsVar a f => ∃ x, Holds E (setVar ρ a x) f
  | .forallVar a f => ∀ x, Holds E (setVar ρ a x) f

def quantifierRank : Formula → Nat
  | .equal _ _ | .adjacent _ _ => 0
  | .disj f g | .conj f g => max (quantifierRank f) (quantifierRank g)
  | .existsVar _ f | .forallVar _ f => quantifierRank f + 1

def distanceFormula : Nat → Fin 3 → Fin 3 → Fin 3 → Formula
  | 0, a, b, _ => .disj (.equal a b) (.adjacent a b)
  | k+1, a, b, c =>
      .existsVar c (.conj (distanceFormula k a c b) (distanceFormula k c b a))

/-- Reflexive adjacency, squared at each step (paths of length at most 2^k). -/
def Reach {V : Type} (E : V → V → Prop) : Nat → V → V → Prop
  | 0, x, y => x = y ∨ E x y
  | k+1, x, y => ∃ z, Reach E k x z ∧ Reach E k z y

theorem distanceFormula_rank (k : Nat) (a b c : Fin 3) :
    quantifierRank (distanceFormula k a b c) = k := by
  induction k generalizing a b c with
  | zero => rfl
  | succ k ih => simp [distanceFormula, quantifierRank, ih]

theorem distanceFormula_semantics {V : Type} (E : V → V → Prop)
    (k : Nat) (a b c : Fin 3) (hab : a ≠ b) (hac : a ≠ c)
    (hbc : b ≠ c) (ρ : Fin 3 → V) :
    Holds E ρ (distanceFormula k a b c) ↔ Reach E k (ρ a) (ρ b) := by
  induction k generalizing a b c ρ with
  | zero => rfl
  | succ k ih =>
    simp only [distanceFormula, Holds, Reach]
    constructor
    · rintro ⟨z, hl, hr⟩
      have l := (ih a c b hac hab hbc.symm (setVar ρ c z)).mp hl
      have r := (ih c b a hbc.symm hac.symm hab.symm (setVar ρ c z)).mp hr
      exact ⟨z, by simpa [setVar, hac] using l, by simpa [setVar, hbc] using r⟩
    · rintro ⟨z, hl, hr⟩
      refine ⟨z, ?_, ?_⟩
      · apply (ih a c b hac hab hbc.symm (setVar ρ c z)).mpr
        simpa [setVar, hac] using hl
      · apply (ih c b a hbc.symm hac.symm hab.symm (setVar ρ c z)).mpr
        simpa [setVar, hbc] using hr

def connectedSentence (k : Nat) : Formula :=
  .forallVar 0 (.forallVar 1 (distanceFormula k 0 1 2))

theorem connectedSentence_rank (k : Nat) :
    quantifierRank (connectedSentence k) = k + 2 := by
  simp [connectedSentence, quantifierRank, distanceFormula_rank, Nat.add_assoc]

theorem connectedSentence_semantics {V : Type} (E : V → V → Prop)
    (k : Nat) (ρ : Fin 3 → V) :
    Holds E ρ (connectedSentence k) ↔ ∀ x y, Reach E k x y := by
  simp only [connectedSentence, Holds]
  have h01 : (0 : Fin 3) ≠ 1 := by decide
  have h02 : (0 : Fin 3) ≠ 2 := by decide
  have h12 : (1 : Fin 3) ≠ 2 := by decide
  constructor
  · intro h x y
    have hh := (distanceFormula_semantics E k 0 1 2 h01 h02 h12
      (setVar (setVar ρ 0 x) 1 y)).mp (h x y)
    simpa [setVar, h01] using hh
  · intro h x y
    apply (distanceFormula_semantics E k 0 1 2 h01 h02 h12
      (setVar (setVar ρ 0 x) 1 y)).mpr
    simpa [setVar, h01] using h x y

/-- Two concrete eight-vertex models: C8 and C4 disjoint union C4. -/
def cycle8 (i j : Fin 8) : Prop :=
  (i.val + 1) % 8 = j.val ∨ (j.val + 1) % 8 = i.val

def twoCycle4 (i j : Fin 8) : Prop :=
  i.val / 4 = j.val / 4 ∧
    ((i.val + 1) % 4 = j.val % 4 ∨ (j.val + 1) % 4 = i.val % 4)

instance (i j : Fin 8) : Decidable (cycle8 i j) := by
  unfold cycle8
  infer_instance

instance (i j : Fin 8) : Decidable (twoCycle4 i j) := by
  unfold twoCycle4
  infer_instance

instance {m : Nat} (E : Fin m → Fin m → Prop) [∀ i j, Decidable (E i j)]
    (k : Nat) (x y : Fin m) : Decidable (Reach E k x y) := by
  induction k generalizing x y with
  | zero =>
    change Decidable (x = y ∨ E x y)
    infer_instance
  | succ k ih =>
    letI (a b : Fin m) : Decidable (Reach E k a b) := ih a b
    change Decidable (∃ z, Reach E k x z ∧ Reach E k z y)
    infer_instance

/-- The entire induced one-ball is a three-vertex path with its root in the middle:
    each root has exactly two distinct neighbors, neither adjacent to the other. -/
def allRootedOnePaths (E : Fin 8 → Fin 8 → Prop) : Prop :=
  (∀ i, ¬ E i i) ∧ (∀ i j, E i j ↔ E j i) ∧
  ∀ i, ∃ l r, l ≠ i ∧ r ≠ i ∧ l ≠ r ∧ ¬ E l r ∧
    (∀ j, E i j ↔ j = l ∨ j = r)

instance (E : Fin 8 → Fin 8 → Prop) [∀ i j, Decidable (E i j)] :
    Decidable (allRootedOnePaths E) := by
  unfold allRootedOnePaths
  infer_instance

set_option maxRecDepth 8192 in
set_option maxHeartbeats 8000000 in
theorem cycle8_rooted_one_paths : allRootedOnePaths cycle8 := by decide

set_option maxRecDepth 8192 in
set_option maxHeartbeats 8000000 in
theorem twoCycle4_rooted_one_paths : allRootedOnePaths twoCycle4 := by decide

set_option maxRecDepth 8192 in
set_option maxHeartbeats 8000000 in
theorem cycle8_reach_two : ∀ x y : Fin 8, Reach cycle8 2 x y := by decide

set_option maxRecDepth 8192 in
set_option maxHeartbeats 8000000 in
theorem twoCycle4_cross_not_reached : ¬ Reach twoCycle4 2 0 4 := by decide

theorem concrete_fo3_distinguishing_sentence :
    allRootedOnePaths cycle8 ∧ allRootedOnePaths twoCycle4 ∧
      ∃ f : Formula, quantifierRank f = 4 ∧
        (∀ ρ : Fin 3 → Fin 8, Holds cycle8 ρ f) ∧
        (∀ ρ : Fin 3 → Fin 8, ¬ Holds twoCycle4 ρ f) := by
  refine ⟨cycle8_rooted_one_paths, twoCycle4_rooted_one_paths,
    connectedSentence 2, connectedSentence_rank 2, ?_, ?_⟩
  · intro ρ
    exact (connectedSentence_semantics cycle8 2 ρ).mpr cycle8_reach_two
  · intro ρ h
    exact twoCycle4_cross_not_reached ((connectedSentence_semantics twoCycle4 2 ρ).mp h 0 4)

#print axioms distanceFormula_rank
#print axioms distanceFormula_semantics
#print axioms connectedSentence_rank
#print axioms connectedSentence_semantics
#print axioms cycle8_rooted_one_paths
#print axioms twoCycle4_rooted_one_paths
#print axioms cycle8_reach_two
#print axioms twoCycle4_cross_not_reached
#print axioms concrete_fo3_distinguishing_sentence

end FO4.ConstraintIsolation
