import Bridge.Laws
import Verification.OriginalSpec

namespace Bridge
open OAI.Algorithms.SubexponentialSAT

private def strip (lit : Int) := (lit.natAbs - 1, decide (lit > 0))
def fromRaw (xs : Array (List Int)) : Std.Sat.CNF Nat := ⟨xs.map (List.map strip)⟩

private theorem mapped {α β : Type} (g : α → Option β) (p : α → β)
    (ok : ∀ x y, g x = some y → p x = y)
    (xs : List α) (ys : List β) (h : xs.mapM g = some ys) : xs.map p = ys := by
  induction xs generalizing ys with
  | nil => simpa using h
  | cons x xs ih =>
    cases e : g x with
    | none => simp [List.mapM_cons, e] at h
    | some y =>
      cases d : xs.mapM g with
      | none => simp [List.mapM_cons, e, d] at h
      | some zs =>
        simp [List.mapM_cons, e, d] at h
        subst ys
        exact congrArg₂ List.cons (ok x y e) (ih zs d)

theorem decode_eq {n : ℕ} {xs : Array (List Int)} {f : Std.Sat.CNF Nat}
    (h : IMBench.decodeCNF n xs = some f) : fromRaw xs = f := by
  change (do
    guard (n > 0)
    let rows ← xs.mapM (readRow n)
    pure (Std.Sat.CNF.mk rows)) = some f at h
  rw [Array.mapM_eq_mapM_toList] at h
  cases e : xs.toList.mapM (readRow n) with
  | none => simp [guard, e] at h
  | some rs =>
    by_cases hn : n > 0
    · simp [guard, hn, e] at h
      subst f
      have eq : xs.toList.map (List.map strip) = rs := by
        apply mapped (readRow n) _ _ _ _ e
        intro r row er
        unfold readRow at er
        by_cases ok : (r.length == 3 && (r.map Int.natAbs).eraseDups.length == 3) = true
        · simp only [guard, ok, ↓reduceIte, pure_bind] at er
          apply mapped (readLit n) _ _ _ _ er
          intro x y hy
          unfold readLit at hy
          by_cases bound : (x != 0 && decide (x.natAbs ≤ n)) = true
          · rw [guard, ite_eq_left bound] at hy
            exact Option.some.inj hy
          · rw [guard, ite_eq_right bound] at hy; cases hy
        · rw [guard, ite_eq_right ok] at er; cases er
      rw [← eq]
      simp [fromRaw, ← Array.toList_map]
    · rw [guard, ite_eq_right hn] at h; cases h

private theorem no_model : (fromRaw Spec.input).Unsat := by
  intro a
  apply Bool.eq_false_iff.mpr
  intro ha
  apply Spec.original_no_model (fun i => a (i-1))
  intro i
  have h := Array.all_eq_true_iff_forall_mem.mp ha
  have hm : (Spec.input[i.val].map strip) ∈ (fromRaw Spec.input).clauses := by
    exact Array.mem_map.mpr ⟨_,Array.getElem_mem i.isLt,rfl⟩
  have hl := h _ hm
  obtain ⟨l, hl, he⟩ := List.any_eq_true.mp hl
  obtain ⟨x, hx, rfl⟩ := List.mem_map.mp hl
  exact List.any_eq_true.mpr ⟨x,hx,by by_cases hp : x > 0 <;> simpa [Spec.litOK, strip, hp] using he⟩

set_option maxHeartbeats 6000000 in
theorem input_valid : IMBench.decodeCNF 90 Spec.input = some (fromRaw Spec.input) := by
  have ok : (IMBench.decodeCNF 90 Spec.input).isSome = true := by decide +kernel
  obtain ⟨f,h⟩ := Option.isSome_iff_exists.mp ok
  exact (decode_eq h) ▸ h

theorem block380_zero : SAT.count (SAT.normalize (pack 90 (fromRaw Spec.input))) = 0 := by
  rw [SAT.count_normalize]
  exact (zero_iff input_valid).mpr no_model

end Bridge
