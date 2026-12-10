import Target

private theorem ternary_gate (e : Fin 2 → Fin 4) :
    Function.Injective e →
      Function.Bijective (fun r : ZMod 3 × ZMod 3 => fun i => pwGateRow pwF3 r (e i)) := by
  revert e
  unfold Function.Bijective Function.Injective Function.Surjective
  decide

private theorem collision : ¬ pwIsIndexOneOA 6 3 (pwCircuitRow pwF3 pwF3 pwF3) := by
  intro h
  have he : Function.Injective (![0, 2, 4] : Fin 3 → Fin 6) := by
    unfold Function.Injective
    decide
  let columns : Fin 3 ↪ Fin 6 := ⟨![0, 2, 4], he⟩
  have hab : (fun i => pwCircuitRow pwF3 pwF3 pwF3 (0, 0, 0) (columns i)) =
      fun i => pwCircuitRow pwF3 pwF3 pwF3 (0, 1, 0) (columns i) := by
    change (fun i : Fin 3 => pwCircuitRow pwF3 pwF3 pwF3 (0, 0, 0) (![0, 2, 4] i)) =
      fun i : Fin 3 => pwCircuitRow pwF3 pwF3 pwF3 (0, 1, 0) (![0, 2, 4] i)
    funext i
    fin_cases i <;> decide
  have hf := (h columns).injective hab
  exact (by decide : ((0, 0, 0) : ZMod 3 × ZMod 3 × ZMod 3) ≠ (0, 1, 0)) hf

theorem wishpool_solution : wishpool_target_prop := by
  exact ⟨fun e => ternary_gate e e.injective, collision⟩
