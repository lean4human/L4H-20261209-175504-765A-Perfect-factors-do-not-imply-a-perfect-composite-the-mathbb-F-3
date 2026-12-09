import Mathlib

-- Source eq. (circuit)/(wires): A(x,y)=(u,v), B(u,z)=(p,w), C(v,w)=(q,r),
-- U(x,y,z)=(p,q,r), i.e. U = C^{(23)} B^{(13)} A^{(12)}.
def pwComposite {X : Type} (A B C : X × X → X × X) (x y z : X) : X × X × X :=
  ((B ((A (x, y)).1, z)).1,
   (C ((A (x, y)).2, (B ((A (x, y)).1, z)).2)).1,
   (C ((A (x, y)).2, (B ((A (x, y)).1, z)).2)).2)

-- The graph of U: one row (x,y,z,p,q,r) per input triple.
def pwCircuitRow {X : Type} (A B C : X × X → X × X) (t : X × X × X) : Fin 6 → X :=
  ![t.1, t.2.1, t.2.2,
    (pwComposite A B C t.1 t.2.1 t.2.2).1,
    (pwComposite A B C t.1 t.2.1 t.2.2).2.1,
    (pwComposite A B C t.1 t.2.1 t.2.2).2.2]

-- The graph of a map F : X^2 → X^2: rows (a,b,F_1(a,b),F_2(a,b)).
def pwGateRow {X : Type} (F : X × X → X × X) (t : X × X) : Fin 4 → X :=
  ![t.1, t.2, (F t).1, (F t).2]

-- Index-one strength-s orthogonal array.
def pwIsIndexOneOA {R X : Type} (n s : ℕ) (row : R → Fin n → X) : Prop :=
  ∀ e : Fin s ↪ Fin n, Function.Bijective (fun r : R => fun i : Fin s => row r (e i))

-- The source's ternary gate F(a,b) = (a+b, a-b) over F_3.
def pwF3 (t : ZMod 3 × ZMod 3) : ZMod 3 × ZMod 3 := (t.1 + t.2, t.1 - t.2)

def wishpool_target_prop : Prop :=
  pwIsIndexOneOA 4 2 (pwGateRow pwF3) ∧
    ¬ pwIsIndexOneOA 6 3 (pwCircuitRow pwF3 pwF3 pwF3)
