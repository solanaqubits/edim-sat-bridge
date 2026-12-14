import Bridge.Block

open Bridge OAI.Algorithms.SubexponentialSAT

-- Executable regression tests, separate from kernel proofs.
private def score (n : Nat) (rows : Array (List Int)) : Option Nat :=
  (IMBench.decodeCNF n rows).map fun f => SAT.count (SAT.normalize (pack n f))

#guard score 3 #[] == some 8
#guard score 3 #[[1,2,3]] == some 7
#guard score 4 #[[1,2,3]] == some 14
#guard score 4 #[[1,2,3],[3,1,2]] == some 14
#guard score 3 #[[1,2,3],[-1,2,3]] == some 6
#guard score 3 #[[1,2,4]] == none
#guard score 3 #[[0,2,3]] == none
#guard score 3 #[[1,-1,2]] == none
#guard score 3 #[[1,2]] == none
#guard score 0 #[] == none
