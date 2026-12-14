import Bridge.Translate

namespace Bridge
open OAI.Algorithms.SubexponentialSAT
variable {n : ℕ} {f : Std.Sat.CNF Nat} {raw : Array (List Int)}

private theorem clause_eval (row : Std.Sat.CNF.Clause Nat)
    (valid : ∀ l ∈ row, l.1 < n) (a : Nat → Bool) :
    (clause n row).eval (fun i => a i.val) = row.eval a := by
  apply Bool.eq_iff_iff.mpr
  simp only [SAT.Clause.eval_eq_true, clause, List.mem_toFinset, List.mem_filterMap,
    Std.Sat.CNF.Clause.eval, List.any_eq_true]
  constructor
  · rintro ⟨y, ⟨l, hl, h⟩, hy⟩
    simp only [bounded, valid l hl, ↓reduceDIte, Option.some.injEq] at h
    subst y
    exact ⟨l, hl, hy⟩
  · rintro ⟨l, hl, h⟩
    exact ⟨⟨⟨l.1, valid l hl⟩, l.2⟩, ⟨l, hl, by simp [bounded, valid l hl]⟩, h⟩

theorem pointwise (h : IMBench.decodeCNF n raw = some f) (a : Nat → Bool) :
    (pack n f).eval (fun i => a i.val) = f.eval a := by
  apply Bool.eq_iff_iff.mpr
  simp only [SAT.CNF.eval_eq_true, pack, List.mem_toFinset, List.mem_map,
    Array.mem_toList_iff, Std.Sat.CNF.eval, Array.all_eq_true_iff_forall_mem]
  constructor
  · intro p row hr
    rw [← clause_eval row (decoded h row hr).2 a]
    exact p _ ⟨row,hr,rfl⟩
  · rintro p _ ⟨row,hr,rfl⟩
    rw [clause_eval row (decoded h row hr).2 a]
    exact p row hr

theorem width (h : IMBench.decodeCNF n raw = some f) : SAT.WidthAtMost 3 (pack n f) := by
  intro c hc
  simp only [pack, List.mem_toFinset, List.mem_map, Array.mem_toList_iff] at hc
  obtain ⟨row,hr,rfl⟩ := hc
  unfold clause
  exact (List.toFinset_card_le _).trans
    ((List.length_filterMap_le _ _).trans (decoded h row hr).1.le)

theorem model_set (h : IMBench.decodeCNF n raw = some f) :
    SAT.satisfyingAssignments (pack n f) = models n f := by
  ext a
  have hx : (fun i : Fin n => extend a i.val) = a := by
    funext i
    simp [extend]
  have he := pointwise h (extend a)
  rw [hx] at he
  simp [models, he]

theorem count (h : IMBench.decodeCNF n raw = some f) :
    SAT.count (pack n f) = (models n f).card :=
  congrArg Finset.card (model_set h)

theorem normalized_count (h : IMBench.decodeCNF n raw = some f) :
    SAT.count (SAT.normalize (pack n f)) = (models n f).card := by
  rw [SAT.count_normalize, count h]

theorem zero_iff (h : IMBench.decodeCNF n raw = some f) :
    SAT.count (pack n f) = 0 ↔ f.Unsat := by
  rw [SAT.count_eq_zero_iff]
  constructor
  · intro no a
    cases ha : f.eval a with
    | false => rfl
    | true => exact False.elim (no ⟨_, (pointwise h a).trans ha⟩)
  · rintro hu ⟨a, ha⟩
    have he := pointwise h (extend a)
    have hx : (fun i : Fin n => extend a i.val) = a := by
      funext i
      simp [extend]
    rw [hx, ha, hu] at he
    contradiction
end Bridge
