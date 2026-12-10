import Mathlib

open Polynomial

abbrev KlostermeyerF2 := ZMod 2

inductive KlostermeyerEvenReading where
  | exponents | degree | support | zeroConstant | divisibleByX | reflection

def KlostermeyerDomain (e : KlostermeyerEvenReading) (p : KlostermeyerF2[X]) : Prop :=
  match e with
  | .exponents => ∀ n ∈ p.support, Even n
  | .degree => Even p.natDegree
  | .support => Even p.support.card
  | .zeroConstant => p.coeff 0 = 0
  | .divisibleByX => (X : KlostermeyerF2[X]) ∣ p
  | .reflection => p.comp (-X) = p

def KlostermeyerSourceParity (p : KlostermeyerF2[X]) (m : ℕ) : Prop :=
  (p.coeff 0 ≠ 0 → Odd m) ∧ (p.coeff 0 = 0 → Even m)

def KlostermeyerDisplayedRepresentation (p : KlostermeyerF2[X]) : Prop :=
  ∃ (m : ℕ) (k : Fin m → ℕ),
    p = ∑ i : Fin m, (X : KlostermeyerF2[X]) ^ (2 ^ k i) ∧ KlostermeyerSourceParity p m

def KlostermeyerConstantRepresentation (p : KlostermeyerF2[X]) : Prop :=
  ∃ (c : KlostermeyerF2) (m : ℕ) (k : Fin m → ℕ),
    p = C c + ∑ i : Fin m, (X : KlostermeyerF2[X]) ^ (2 ^ k i) ∧
      KlostermeyerSourceParity p m

def KlostermeyerPublishedIff (e : KlostermeyerEvenReading) : Prop :=
  ∀ p : KlostermeyerF2[X], KlostermeyerDomain e p →
    (p.comp (X + 1) = p ↔ KlostermeyerDisplayedRepresentation p)

def KlostermeyerOptionalConstantIff (e : KlostermeyerEvenReading) : Prop :=
  ∀ p : KlostermeyerF2[X], KlostermeyerDomain e p →
    (p.comp (X + 1) = p ↔ KlostermeyerConstantRepresentation p)

/-- The complete conjecture across the stated readings and representation variants. -/
def wishpool_target_prop : Prop :=
  ∃ e : KlostermeyerEvenReading, KlostermeyerPublishedIff e ∨ KlostermeyerOptionalConstantIff e
