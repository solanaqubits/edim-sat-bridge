import Bridge.Translate

-- Frozen goals only. No access to Bridge.Laws or any proof in that module.
namespace Bridge
open OAI.Algorithms.SubexponentialSAT
variable {n : ℕ} {f : Std.Sat.CNF Nat} {raw : Array (List Int)}

theorem pointwise (h : IMBench.decodeCNF n raw = some f) (a : Nat → Bool) :
    (pack n f).eval (fun i => a i.val) = f.eval a := by sorry

theorem width (h : IMBench.decodeCNF n raw = some f) : SAT.WidthAtMost 3 (pack n f) := by sorry

theorem model_set (h : IMBench.decodeCNF n raw = some f) :
    SAT.satisfyingAssignments (pack n f) = models n f := by sorry

theorem count (h : IMBench.decodeCNF n raw = some f) :
    SAT.count (pack n f) = (models n f).card := by sorry

theorem normalized_count (h : IMBench.decodeCNF n raw = some f) :
    SAT.count (SAT.normalize (pack n f)) = (models n f).card := by sorry

theorem zero_iff (h : IMBench.decodeCNF n raw = some f) :
    SAT.count (pack n f) = 0 ↔ f.Unsat := by sorry

end Bridge
