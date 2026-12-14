import Bridge.Translate

-- Frozen goals only. No access to Bridge.Laws or any proof in that module.
namespace Bridge
open OAI.Algorithms.SubexponentialSAT
variable {n : ℕ} {f : Std.Sat.CNF Nat} {raw : Array (List Int)}

theorem width (h : IMBench.decodeCNF n raw = some f) : SAT.WidthAtMost 2 (pack n f) := by sorry

end Bridge
