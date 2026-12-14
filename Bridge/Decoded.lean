import Bridge.EDIM

namespace Bridge

def Valid (n : Nat) (f : Std.Sat.CNF Nat) : Prop :=
  ∀ row ∈ f.clauses, row.length = 3 ∧ ∀ lit ∈ row, lit.1 < n

private theorem outputs {α β : Type} (g : α → Option β) (xs : List α)
    (ys : List β) (h : xs.mapM g = some ys) :
    ys.length = xs.length ∧ ∀ y ∈ ys, ∃ x ∈ xs, g x = some y := by
  induction xs generalizing ys with
  | nil =>
    simp at h
    subst ys
    simp
  | cons x xs ih =>
    cases e : g x with
    | none => simp [List.mapM_cons, e] at h
    | some y =>
      cases d : xs.mapM g with
      | none => simp [List.mapM_cons, e, d] at h
      | some zs =>
        simp [List.mapM_cons, e, d] at h
        subst ys
        have ⟨hlen, hall⟩ := ih zs d
        refine ⟨by simp [hlen], ?_⟩
        intro z hz
        rcases List.mem_cons.mp hz with rfl|hz
        · exact ⟨x, by simp, e⟩
        obtain ⟨w, hw, eq⟩ := hall z hz
        exact ⟨w, List.mem_cons_of_mem _ hw, eq⟩

def readLit (n : Nat) (lit : Int) : Option (Nat × Bool) := do
  guard (lit != 0 && lit.natAbs <= n)
  return (lit.natAbs - 1, decide (lit > 0))

def readRow (n : Nat) (row : List Int) : Option (List (Nat × Bool)) := do
  guard (row.length == 3 && (row.map Int.natAbs).eraseDups.length == 3)
  row.mapM (readLit n)

theorem decoded {n : Nat} {raw : Array (List Int)} {f : Std.Sat.CNF Nat}
    (h : IMBench.decodeCNF n raw = some f) : Valid n f := by
  change (do
    guard (n > 0)
    let rows ← raw.mapM (readRow n)
    pure (Std.Sat.CNF.mk rows)) = some f at h
  rw [Array.mapM_eq_mapM_toList] at h
  cases e : raw.toList.mapM (readRow n) with
  | none => simp [guard, e] at h
  | some rs =>
    by_cases hn : n > 0
    · simp [guard, hn, e] at h
      subst f
      intro row hr
      obtain ⟨r, _, er⟩ := (outputs _ _ _ e).2 row (by simpa using hr)
      unfold readRow at er
      by_cases ok : (r.length == 3 && (r.map Int.natAbs).eraseDups.length == 3) = true
      · simp only [guard, ok, ↓reduceIte, pure_bind] at er
        have ⟨len, hall⟩ := outputs (readLit n) r row er
        refine ⟨len.trans (by simpa using (Bool.and_eq_true _ _).mp ok |>.1), ?_⟩
        intro lit hl
        obtain ⟨x, _, eq⟩ := hall lit hl
        unfold readLit at eq
        by_cases bound : (x != 0 && decide (x.natAbs ≤ n)) = true
        · rw [guard, ite_eq_left bound] at eq
          change some (x.natAbs - 1, decide (x > 0)) = some lit at eq
          have eq := Option.some.inj eq
          have hx : x.natAbs ≤ n := of_decide_eq_true ((Bool.and_eq_true _ _).mp bound).2
          subst lit
          simp only
          omega
        · rw [guard, ite_eq_right bound] at eq; cases eq
      · rw [guard, ite_eq_right ok] at er; cases er
    · rw [guard, ite_eq_right hn] at h; cases h

end Bridge
