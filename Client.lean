import Bridge

open OAI.Algorithms.SubexponentialSAT

-- A consumer checks the row count, decoder, width and count on the same input.
set_option maxHeartbeats 6000000 in
example : Spec.input.size = 380 ∧
    ∃ f, IMBench.decodeCNF 90 Spec.input = some f ∧
      SAT.WidthAtMost 3 (Bridge.pack 90 f) ∧
      SAT.count (SAT.normalize (Bridge.pack 90 f)) = 0 :=
  ⟨by decide +kernel, _, Bridge.input_valid, Bridge.width Bridge.input_valid,
    Bridge.block380_zero⟩

-- Export the actual Lean constant for external SAT tools.
def main : IO Unit := do
  IO.println s!"p cnf 90 {Spec.input.size}"
  for row in Spec.input do
    IO.println (String.intercalate " " (row.map toString) ++ " 0")
