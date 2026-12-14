import Init
set_option maxRecDepth 8000
def literal (a : Nat → Prop) (x : Int) : Prop :=
  if x > 0 then a x.natAbs else ¬ a x.natAbs

def clause (a : Nat → Prop) : List Int → Prop
  | [] => False
  | l::ls => literal a l ∨ clause a ls
def rowsBlock0 : Array (List Int) := #[[1,2,3],[1,-2,-3],[-1,2,-3],[-1,-2,3],[4,5,-6],[4,-5,6],[-4,5,6],[-4,-5,-6],[7,8,-9],[7,-8,9],[-7,8,9],[-7,-8,-9],[1,4,-7],[1,-4,7],[-1,4,7],[-1,-4,-7],[2,5,-8],[2,-5,8],[-2,5,8],[-2,-5,-8],[3,6,-9],[3,-6,9],[-10,9,-2],[-11,-10,-2]]
def rowsBlock24 : Array (List Int) := #[[-12,11,2],[-13,12,4],[14,-13,-7],[-15,14,8],[16,-15,14],[17,16,10],[18,17,-12],[19,18,-16],[20,-19,-16],[-21,20,3],[22,-21,15],[-23,22,-15],[-24,-23,-3],[-25,-24,-6],[26,-25,-20],[27,26,-19],[-28,27,17],[29,28,13],[30,29,4],[-31,-30,22],[32,-31,3],[-33,-32,24],[34,-33,7],[35,-34,29]]
def rowsBlock48 : Array (List Int) := #[[36,35,20],[37,36,-28],[-38,37,-27],[-39,-38,28],[40,39,2],[-41,40,-4],[-42,41,14],[-43,42,-33],[44,43,24],[-45,44,13],[46,-45,24],[-47,46,-13],[48,-47,-32],[-49,-48,-8],[50,49,-36],[-51,50,-9],[52,51,11],[53,-52,33],[-54,-53,-31],[55,-54,-18],[-56,55,14],[-57,-56,3],[58,57,-23],[59,-58,-12]]
def rowsBlock72 : Array (List Int) := #[[-60,-59,5],[61,-60,-17],[62,61,46],[63,62,1],[64,-63,-37],[-65,-64,-15],[66,-65,-64],[-67,-66,-26],[-68,67,20],[-69,-68,-65],[-70,69,30],[71,70,-32],[-72,-71,49],[-73,-72,18],[74,73,22],[-75,-74,1],[-76,75,-44],[-77,76,37],[-78,77,-20],[79,-78,22],[80,-79,44],[81,80,-63],[-82,81,23],[-83,82,-13]]
def rowsBlock96 : Array (List Int) := #[[-84,-83,-75],[85,-84,-78],[86,85,-14],[-87,-86,85],[88,-87,-34],[89,-88,-72],[-90,-89,58],[-69,29,35],[84,45,26],[-49,88,6],[56,-21,-75],[-75,-64,81],[-4,26,-45],[83,-29,64],[4,20,-74],[-19,-16,-25],[-26,-58,36],[-52,70,-75],[17,49,27],[-90,-67,76],[47,1,-58],[67,-78,-9],[53,-26,75],[37,-62,-3]]
def rowsBlock120 : Array (List Int) := #[[29,-28,67],[80,-26,52],[53,50,27],[-73,2,-59],[22,10,-85],[69,-84,6],[-40,-45,73],[-51,16,-60],[19,-64,14],[-34,90,-14],[14,-4,-7],[44,6,35],[-23,-69,-86],[87,9,48],[-75,-48,41],[33,-36,-34],[-36,-79,53],[10,37,-45],[37,81,-4],[90,42,-35],[-67,39,35],[-60,5,-61],[-26,16,-8],[-84,6,-35]]
def rowsBlock144 : Array (List Int) := #[[2,-73,-64],[10,-53,33],[46,-7,-30],[-75,63,51],[32,-37,-60],[75,-80,-70],[-2,59,58],[32,-1,39],[-90,36,73],[-51,73,38],[76,13,-5],[-76,-47,49],[58,54,38],[86,-17,-65],[33,30,69],[-31,88,27],[-59,-18,-38],[-37,33,-65],[-56,-51,17],[81,59,-83],[84,-9,-11],[-62,-26,9],[68,75,35],[-11,-9,-17]]
def rowsBlock168 : Array (List Int) := #[[20,28,22],[-60,-18,-31],[-70,-83,-36],[19,73,23],[64,-44,-37],[26,-70,-2],[4,15,54],[-73,67,-33],[-41,-49,-59],[-89,-50,-52],[5,83,84],[21,30,-51],[32,5,-69],[60,62,-65],[-77,-65,-37],[74,53,19],[-63,-2,29],[86,-75,-12],[-33,44,-55],[-17,-10,55],[54,35,55],[-89,53,-81],[-26,59,-1],[-82,86,-70]]
def rowsBlock192 : Array (List Int) := #[[48,-58,-49],[-71,-24,-65],[-13,28,74],[-6,-90,-1],[74,-70,-34],[63,-10,-61],[-62,-38,39],[61,84,-30],[56,-27,66],[-68,62,-81],[62,-45,-2],[-26,-88,4],[-53,-34,-62],[-8,-51,56],[7,88,-37],[-26,-56,-67],[33,23,58],[-90,75,-7],[42,-44,7],[9,-54,6],[-60,61,-83],[27,-50,13],[-32,47,21],[83,3,-38]]
def rowsBlock216 : Array (List Int) := #[[21,54,74],[88,4,-16],[3,-15,8],[-69,40,-19],[-48,28,54],[20,73,33],[-2,-38,-7],[-68,-37,-59],[-10,2,60],[55,9,54],[-35,72,56],[2,-67,-52],[-86,70,-19],[2,-42,38],[-1,81,-60],[-87,-15,-28],[-86,78,75],[-90,11,89],[5,-52,42],[-41,48,87],[42,14,-68],[-69,-10,-79],[-62,-2,67],[47,22,-11]]
def rowsBlock240 : Array (List Int) := #[[-79,-82,24],[8,-70,49],[41,34,-39],[-11,51,-64],[88,-35,-1],[-65,81,-69],[3,-70,-1],[-25,90,30],[7,-74,-34],[58,32,-59],[13,63,-90],[70,13,55],[-37,-12,-15],[-50,-6,-65],[87,85,16],[-90,72,68],[-9,-88,31],[65,-67,15],[-43,59,-26],[-6,-48,17],[80,69,-49],[86,58,-69],[-45,44,88],[45,47,28]]
def rowsBlock264 : Array (List Int) := #[[31,3,-23],[73,62,16],[-26,32,53],[-46,13,88],[-68,-51,70],[66,86,-12],[-88,-32,25],[-21,-64,62],[-42,22,-39],[-74,7,-61],[-32,50,-33],[68,3,-55],[-41,47,68],[-54,-22,28],[77,-20,84],[-60,-19,45],[21,-44,-16],[49,-39,-53],[-49,34,71],[66,16,50],[-17,-68,80],[-16,50,-86],[-87,-33,51],[30,32,49]]
def rowsBlock288 : Array (List Int) := #[[1,-39,-50],[-14,-8,85],[-27,62,4],[-32,42,-80],[-90,-23,69],[-12,64,-45],[-53,-58,-64],[-27,-5,9],[39,-23,36],[17,-1,-26],[-23,20,69],[-43,-56,-63],[-15,84,85],[-50,-38,88],[-3,85,83],[-57,-60,6],[-14,17,48],[-39,63,20],[71,-27,-79],[39,21,-3],[-63,-67,-30],[40,-48,-77],[-44,-69,-63],[27,-26,-7]]
def rowsBlock312 : Array (List Int) := #[[-8,29,-10],[90,77,38],[82,-56,16],[18,-8,-29],[-27,14,-13],[-80,-62,-14],[-27,58,63],[-42,-34,66],[90,3,87],[3,35,-45],[-55,-86,38],[39,-52,42],[30,72,5],[-53,-56,18],[-79,48,88],[-25,-57,32],[63,-30,-7],[-48,-74,-50],[-49,75,-65],[-63,-21,33],[-76,-7,-73],[83,89,77],[84,75,60],[6,72,-86]]
def rowsBlock336 : Array (List Int) := #[[9,-45,79],[-66,-9,-69],[75,55,-62],[58,-51,-72],[-64,66,39],[-4,-65,-54],[83,-52,85],[6,-40,-86],[-13,-28,-51],[-86,20,44],[89,63,50],[36,9,-53],[35,-55,72],[-39,30,-25],[37,-59,26],[-10,40,-64],[59,-28,-16],[-63,78,-40],[-83,-38,49],[-69,-20,-16],[40,-59,58],[60,8,-53],[89,22,-12],[-19,-39,67]]
def rowsBlock360 : Array (List Int) := #[[-85,50,-56],[-55,80,89],[-52,23,-58],[24,-38,-73],[70,57,26],[21,15,-22],[-35,74,-18],[-51,-3,-70],[28,-32,25],[-32,-43,76],[31,-55,-44],[-18,-4,-79],[-90,66,3],[7,85,68],[55,64,-6],[62,-1,41],[8,20,77],[3,38,-90],[-3,6,9],[-3,-6,-9]]

def rows : Array (List Int) := rowsBlock0 ++ rowsBlock24 ++ rowsBlock48 ++ rowsBlock72 ++ rowsBlock96 ++ rowsBlock120 ++ rowsBlock144 ++ rowsBlock168 ++ rowsBlock192 ++ rowsBlock216 ++ rowsBlock240 ++ rowsBlock264 ++ rowsBlock288 ++ rowsBlock312 ++ rowsBlock336 ++ rowsBlock360
theorem unsat (a : Nat → Prop) (h : ∀ i : Fin rows.size, clause a rows[i.val]) : False := by
  have fromFull (c : List Int) (hc : c ∈ rows) : clause a c := by
    obtain ⟨j, hj, heq⟩ := Array.mem_iff_getElem.mp hc
    exact heq ▸ h ⟨j,hj⟩
  have atBlock0 (i : Fin rowsBlock0.size) : clause a rowsBlock0[i.val] := by
    have hi : rowsBlock0[i.val] ∈ rowsBlock0 := Array.mem_iff_getElem.mpr ⟨i.val, i.isLt, rfl⟩
    exact fromFull _ (Array.mem_append_left rowsBlock360 (Array.mem_append_left rowsBlock336 (Array.mem_append_left rowsBlock312 (Array.mem_append_left rowsBlock288 (Array.mem_append_left rowsBlock264 (Array.mem_append_left rowsBlock240 (Array.mem_append_left rowsBlock216 (Array.mem_append_left rowsBlock192 (Array.mem_append_left rowsBlock168 (Array.mem_append_left rowsBlock144 (Array.mem_append_left rowsBlock120 (Array.mem_append_left rowsBlock96 (Array.mem_append_left rowsBlock72 (Array.mem_append_left rowsBlock48 (Array.mem_append_left rowsBlock24 hi)))))))))))))))
  have atBlock7 (i : Fin rowsBlock168.size) : clause a rowsBlock168[i.val] := by
    have hi : rowsBlock168[i.val] ∈ rowsBlock168 := Array.mem_iff_getElem.mpr ⟨i.val, i.isLt, rfl⟩
    exact fromFull _ (Array.mem_append_left rowsBlock360 (Array.mem_append_left rowsBlock336 (Array.mem_append_left rowsBlock312 (Array.mem_append_left rowsBlock288 (Array.mem_append_left rowsBlock264 (Array.mem_append_left rowsBlock240 (Array.mem_append_left rowsBlock216 (Array.mem_append_left rowsBlock192 (Array.mem_append_right (rowsBlock0 ++ rowsBlock24 ++ rowsBlock48 ++ rowsBlock72 ++ rowsBlock96 ++ rowsBlock120 ++ rowsBlock144) hi)))))))))
  have atBlock8 (i : Fin rowsBlock192.size) : clause a rowsBlock192[i.val] := by
    have hi : rowsBlock192[i.val] ∈ rowsBlock192 := Array.mem_iff_getElem.mpr ⟨i.val, i.isLt, rfl⟩
    exact fromFull _ (Array.mem_append_left rowsBlock360 (Array.mem_append_left rowsBlock336 (Array.mem_append_left rowsBlock312 (Array.mem_append_left rowsBlock288 (Array.mem_append_left rowsBlock264 (Array.mem_append_left rowsBlock240 (Array.mem_append_left rowsBlock216 (Array.mem_append_right (rowsBlock0 ++ rowsBlock24 ++ rowsBlock48 ++ rowsBlock72 ++ rowsBlock96 ++ rowsBlock120 ++ rowsBlock144 ++ rowsBlock168) hi))))))))
  have atBlock9 (i : Fin rowsBlock216.size) : clause a rowsBlock216[i.val] := by
    have hi : rowsBlock216[i.val] ∈ rowsBlock216 := Array.mem_iff_getElem.mpr ⟨i.val, i.isLt, rfl⟩
    exact fromFull _ (Array.mem_append_left rowsBlock360 (Array.mem_append_left rowsBlock336 (Array.mem_append_left rowsBlock312 (Array.mem_append_left rowsBlock288 (Array.mem_append_left rowsBlock264 (Array.mem_append_left rowsBlock240 (Array.mem_append_right (rowsBlock0 ++ rowsBlock24 ++ rowsBlock48 ++ rowsBlock72 ++ rowsBlock96 ++ rowsBlock120 ++ rowsBlock144 ++ rowsBlock168 ++ rowsBlock192) hi)))))))
  have atBlock15 (i : Fin rowsBlock360.size) : clause a rowsBlock360[i.val] := by
    have hi : rowsBlock360[i.val] ∈ rowsBlock360 := Array.mem_iff_getElem.mpr ⟨i.val, i.isLt, rfl⟩
    exact fromFull _ (Array.mem_append_right (rowsBlock0 ++ rowsBlock24 ++ rowsBlock48 ++ rowsBlock72 ++ rowsBlock96 ++ rowsBlock120 ++ rowsBlock144 ++ rowsBlock168 ++ rowsBlock192 ++ rowsBlock216 ++ rowsBlock240 ++ rowsBlock264 ++ rowsBlock288 ++ rowsBlock312 ++ rowsBlock336) hi)
  have c1 : clause a [1,2,3] := atBlock0 ⟨0, by decide⟩
  have c2 : clause a [1,-2,-3] := atBlock0 ⟨1, by decide⟩
  have c3 : clause a [-1,2,-3] := atBlock0 ⟨2, by decide⟩
  have c4 : clause a [-1,-2,3] := atBlock0 ⟨3, by decide⟩
  have c5 : clause a [4,5,-6] := atBlock0 ⟨4, by decide⟩
  have c6 : clause a [4,-5,6] := atBlock0 ⟨5, by decide⟩
  have c7 : clause a [-4,5,6] := atBlock0 ⟨6, by decide⟩
  have c8 : clause a [-4,-5,-6] := atBlock0 ⟨7, by decide⟩
  have c9 : clause a [7,8,-9] := atBlock0 ⟨8, by decide⟩
  have c10 : clause a [7,-8,9] := atBlock0 ⟨9, by decide⟩
  have c11 : clause a [-7,8,9] := atBlock0 ⟨10, by decide⟩
  have c12 : clause a [-7,-8,-9] := atBlock0 ⟨11, by decide⟩
  have c13 : clause a [1,4,-7] := atBlock0 ⟨12, by decide⟩
  have c14 : clause a [1,-4,7] := atBlock0 ⟨13, by decide⟩
  have c15 : clause a [-1,4,7] := atBlock0 ⟨14, by decide⟩
  have c16 : clause a [-1,-4,-7] := atBlock0 ⟨15, by decide⟩
  have c17 : clause a [2,5,-8] := atBlock0 ⟨16, by decide⟩
  have c18 : clause a [2,-5,8] := atBlock0 ⟨17, by decide⟩
  have c19 : clause a [-2,5,8] := atBlock0 ⟨18, by decide⟩
  have c20 : clause a [-2,-5,-8] := atBlock0 ⟨19, by decide⟩
  have c21 : clause a [3,6,-9] := atBlock0 ⟨20, by decide⟩
  have c22 : clause a [3,-6,9] := atBlock0 ⟨21, by decide⟩
  have c175 : clause a [4,15,54] := atBlock7 ⟨6, by decide⟩
  have c212 : clause a [9,-54,6] := atBlock8 ⟨19, by decide⟩
  have c219 : clause a [3,-15,8] := atBlock9 ⟨2, by decide⟩
  have c379 : clause a [-3,6,9] := atBlock15 ⟨18, by decide⟩
  have c380 : clause a [-3,-6,-9] := atBlock15 ⟨19, by decide⟩
  have c407 : clause a [2,8,-3,6] := by
    apply Classical.byContradiction
    intro denied
    have v0 : ¬ a 2 := fun hv => denied (Or.inl hv)
    have v1 : ¬ a 8 := fun hv => denied (Or.inr (Or.inl hv))
    have v2 : a 3 := Classical.byContradiction (fun hv => denied (Or.inr (Or.inr (Or.inl hv))))
    have v3 : ¬ a 6 := fun hv => denied (Or.inr (Or.inr (Or.inr (Or.inl hv))))
    have h0 : a 9 := Or.elim c379 (fun v => False.elim (v v2)) (fun rest => Or.elim rest (fun v => False.elim (v3 v)) (fun rest => Or.elim rest (fun v => v) (fun rest => False.elim rest)))
    have h1 : a 7 := Or.elim c9 (fun v => v) (fun rest => Or.elim rest (fun v => False.elim (v1 v)) (fun rest => Or.elim rest (fun v => False.elim (v h0)) (fun rest => False.elim rest)))
    have h2 : ¬ a 1 := Or.elim c3 (fun v => v) (fun rest => Or.elim rest (fun v => False.elim (v0 v)) (fun rest => Or.elim rest (fun v => False.elim (v v2)) (fun rest => False.elim rest)))
    have h3 : ¬ a 5 := Or.elim c18 (fun v => False.elim (v0 v)) (fun rest => Or.elim rest (fun v => v) (fun rest => Or.elim rest (fun v => False.elim (v1 v)) (fun rest => False.elim rest)))
    have h4 : a 4 := Or.elim c13 (fun v => False.elim (h2 v)) (fun rest => Or.elim rest (fun v => v) (fun rest => Or.elim rest (fun v => False.elim (v h1)) (fun rest => False.elim rest)))
    exact Or.elim c7 (fun v => False.elim (v h4)) (fun rest => Or.elim rest (fun v => False.elim (h3 v)) (fun rest => Or.elim rest (fun v => False.elim (v3 v)) (fun rest => False.elim rest)))
  have c408 : clause a [8,-3,6] := by
    apply Classical.byContradiction
    intro denied
    have v0 : ¬ a 8 := fun hv => denied (Or.inl hv)
    have v1 : a 3 := Classical.byContradiction (fun hv => denied (Or.inr (Or.inl hv)))
    have v2 : ¬ a 6 := fun hv => denied (Or.inr (Or.inr (Or.inl hv)))
    have h0 : a 9 := Or.elim c379 (fun v => False.elim (v v1)) (fun rest => Or.elim rest (fun v => False.elim (v2 v)) (fun rest => Or.elim rest (fun v => v) (fun rest => False.elim rest)))
    have h1 : a 7 := Or.elim c9 (fun v => v) (fun rest => Or.elim rest (fun v => False.elim (v0 v)) (fun rest => Or.elim rest (fun v => False.elim (v h0)) (fun rest => False.elim rest)))
    have h2 : a 2 := Or.elim c407 (fun v => v) (fun rest => Or.elim rest (fun v => False.elim (v0 v)) (fun rest => Or.elim rest (fun v => False.elim (v v1)) (fun rest => Or.elim rest (fun v => False.elim (v2 v)) (fun rest => False.elim rest))))
    have h3 : a 1 := Or.elim c2 (fun v => v) (fun rest => Or.elim rest (fun v => False.elim (v h2)) (fun rest => Or.elim rest (fun v => False.elim (v v1)) (fun rest => False.elim rest)))
    have h4 : a 5 := Or.elim c19 (fun v => False.elim (v h2)) (fun rest => Or.elim rest (fun v => v) (fun rest => Or.elim rest (fun v => False.elim (v0 v)) (fun rest => False.elim rest)))
    have h5 : ¬ a 4 := Or.elim c16 (fun v => False.elim (v h3)) (fun rest => Or.elim rest (fun v => v) (fun rest => Or.elim rest (fun v => False.elim (v h1)) (fun rest => False.elim rest)))
    exact Or.elim c6 (fun v => False.elim (h5 v)) (fun rest => Or.elim rest (fun v => False.elim (v h4)) (fun rest => Or.elim rest (fun v => False.elim (v2 v)) (fun rest => False.elim rest)))
  have c412 : clause a [8,3,6] := by
    apply Classical.byContradiction
    intro denied
    have v0 : ¬ a 8 := fun hv => denied (Or.inl hv)
    have v1 : ¬ a 3 := fun hv => denied (Or.inr (Or.inl hv))
    have v2 : ¬ a 6 := fun hv => denied (Or.inr (Or.inr (Or.inl hv)))
    have h0 : ¬ a 9 := Or.elim c21 (fun v => False.elim (v1 v)) (fun rest => Or.elim rest (fun v => False.elim (v2 v)) (fun rest => Or.elim rest (fun v => v) (fun rest => False.elim rest)))
    have h1 : ¬ a 54 := Or.elim c212 (fun v => False.elim (h0 v)) (fun rest => Or.elim rest (fun v => v) (fun rest => Or.elim rest (fun v => False.elim (v2 v)) (fun rest => False.elim rest)))
    have h2 : ¬ a 15 := Or.elim c219 (fun v => False.elim (v1 v)) (fun rest => Or.elim rest (fun v => v) (fun rest => Or.elim rest (fun v => False.elim (v0 v)) (fun rest => False.elim rest)))
    have h3 : ¬ a 7 := Or.elim c11 (fun v => v) (fun rest => Or.elim rest (fun v => False.elim (v0 v)) (fun rest => Or.elim rest (fun v => False.elim (h0 v)) (fun rest => False.elim rest)))
    have h4 : a 4 := Or.elim c175 (fun v => v) (fun rest => Or.elim rest (fun v => False.elim (h2 v)) (fun rest => Or.elim rest (fun v => False.elim (h1 v)) (fun rest => False.elim rest)))
    have h5 : a 5 := Or.elim c7 (fun v => False.elim (v h4)) (fun rest => Or.elim rest (fun v => v) (fun rest => Or.elim rest (fun v => False.elim (v2 v)) (fun rest => False.elim rest)))
    have h6 : a 1 := Or.elim c14 (fun v => v) (fun rest => Or.elim rest (fun v => False.elim (v h4)) (fun rest => Or.elim rest (fun v => False.elim (h3 v)) (fun rest => False.elim rest)))
    have h7 : a 2 := Or.elim c18 (fun v => v) (fun rest => Or.elim rest (fun v => False.elim (v h5)) (fun rest => Or.elim rest (fun v => False.elim (v0 v)) (fun rest => False.elim rest)))
    exact Or.elim c4 (fun v => False.elim (v h6)) (fun rest => Or.elim rest (fun v => False.elim (v h7)) (fun rest => Or.elim rest (fun v => False.elim (v1 v)) (fun rest => False.elim rest)))
  have c413 : clause a [-5,3,6] := by
    apply Classical.byContradiction
    intro denied
    have v0 : a 5 := Classical.byContradiction (fun hv => denied (Or.inl hv))
    have v1 : ¬ a 3 := fun hv => denied (Or.inr (Or.inl hv))
    have v2 : ¬ a 6 := fun hv => denied (Or.inr (Or.inr (Or.inl hv)))
    have h0 : ¬ a 9 := Or.elim c21 (fun v => False.elim (v1 v)) (fun rest => Or.elim rest (fun v => False.elim (v2 v)) (fun rest => Or.elim rest (fun v => v) (fun rest => False.elim rest)))
    have h1 : a 8 := Or.elim c412 (fun v => v) (fun rest => Or.elim rest (fun v => False.elim (v1 v)) (fun rest => Or.elim rest (fun v => False.elim (v2 v)) (fun rest => False.elim rest)))
    have h2 : a 7 := Or.elim c10 (fun v => v) (fun rest => Or.elim rest (fun v => False.elim (v h1)) (fun rest => Or.elim rest (fun v => False.elim (h0 v)) (fun rest => False.elim rest)))
    have h3 : a 4 := Or.elim c6 (fun v => v) (fun rest => Or.elim rest (fun v => False.elim (v v0)) (fun rest => Or.elim rest (fun v => False.elim (v2 v)) (fun rest => False.elim rest)))
    have h4 : ¬ a 2 := Or.elim c20 (fun v => v) (fun rest => Or.elim rest (fun v => False.elim (v v0)) (fun rest => Or.elim rest (fun v => False.elim (v h1)) (fun rest => False.elim rest)))
    have h5 : ¬ a 1 := Or.elim c16 (fun v => v) (fun rest => Or.elim rest (fun v => False.elim (v h3)) (fun rest => Or.elim rest (fun v => False.elim (v h2)) (fun rest => False.elim rest)))
    exact Or.elim c1 (fun v => False.elim (h5 v)) (fun rest => Or.elim rest (fun v => False.elim (h4 v)) (fun rest => Or.elim rest (fun v => False.elim (v1 v)) (fun rest => False.elim rest)))
  have c414 : clause a [3,6] := by
    apply Classical.byContradiction
    intro denied
    have v0 : ¬ a 3 := fun hv => denied (Or.inl hv)
    have v1 : ¬ a 6 := fun hv => denied (Or.inr (Or.inl hv))
    have h0 : ¬ a 9 := Or.elim c21 (fun v => False.elim (v0 v)) (fun rest => Or.elim rest (fun v => False.elim (v1 v)) (fun rest => Or.elim rest (fun v => v) (fun rest => False.elim rest)))
    have h1 : a 8 := Or.elim c412 (fun v => v) (fun rest => Or.elim rest (fun v => False.elim (v0 v)) (fun rest => Or.elim rest (fun v => False.elim (v1 v)) (fun rest => False.elim rest)))
    have h2 : a 7 := Or.elim c10 (fun v => v) (fun rest => Or.elim rest (fun v => False.elim (v h1)) (fun rest => Or.elim rest (fun v => False.elim (h0 v)) (fun rest => False.elim rest)))
    have h3 : ¬ a 5 := Or.elim c413 (fun v => v) (fun rest => Or.elim rest (fun v => False.elim (v0 v)) (fun rest => Or.elim rest (fun v => False.elim (v1 v)) (fun rest => False.elim rest)))
    have h4 : ¬ a 4 := Or.elim c7 (fun v => v) (fun rest => Or.elim rest (fun v => False.elim (h3 v)) (fun rest => Or.elim rest (fun v => False.elim (v1 v)) (fun rest => False.elim rest)))
    have h5 : a 2 := Or.elim c17 (fun v => v) (fun rest => Or.elim rest (fun v => False.elim (h3 v)) (fun rest => Or.elim rest (fun v => False.elim (v h1)) (fun rest => False.elim rest)))
    have h6 : a 1 := Or.elim c13 (fun v => v) (fun rest => Or.elim rest (fun v => False.elim (h4 v)) (fun rest => Or.elim rest (fun v => False.elim (v h2)) (fun rest => False.elim rest)))
    exact Or.elim c4 (fun v => False.elim (v h6)) (fun rest => Or.elim rest (fun v => False.elim (v h5)) (fun rest => Or.elim rest (fun v => False.elim (v0 v)) (fun rest => False.elim rest)))
  have c415 : clause a [5,6] := by
    apply Classical.byContradiction
    intro denied
    have v0 : ¬ a 5 := fun hv => denied (Or.inl hv)
    have v1 : ¬ a 6 := fun hv => denied (Or.inr (Or.inl hv))
    have h0 : a 3 := Or.elim c414 (fun v => v) (fun rest => Or.elim rest (fun v => False.elim (v1 v)) (fun rest => False.elim rest))
    have h1 : a 9 := Or.elim c379 (fun v => False.elim (v h0)) (fun rest => Or.elim rest (fun v => False.elim (v1 v)) (fun rest => Or.elim rest (fun v => v) (fun rest => False.elim rest)))
    have h2 : a 8 := Or.elim c408 (fun v => v) (fun rest => Or.elim rest (fun v => False.elim (v h0)) (fun rest => Or.elim rest (fun v => False.elim (v1 v)) (fun rest => False.elim rest)))
    have h3 : ¬ a 7 := Or.elim c12 (fun v => v) (fun rest => Or.elim rest (fun v => False.elim (v h2)) (fun rest => Or.elim rest (fun v => False.elim (v h1)) (fun rest => False.elim rest)))
    have h4 : ¬ a 4 := Or.elim c7 (fun v => v) (fun rest => Or.elim rest (fun v => False.elim (v0 v)) (fun rest => Or.elim rest (fun v => False.elim (v1 v)) (fun rest => False.elim rest)))
    have h5 : a 2 := Or.elim c17 (fun v => v) (fun rest => Or.elim rest (fun v => False.elim (v0 v)) (fun rest => Or.elim rest (fun v => False.elim (v h2)) (fun rest => False.elim rest)))
    have h6 : ¬ a 1 := Or.elim c15 (fun v => v) (fun rest => Or.elim rest (fun v => False.elim (h4 v)) (fun rest => Or.elim rest (fun v => False.elim (h3 v)) (fun rest => False.elim rest)))
    exact Or.elim c2 (fun v => False.elim (h6 v)) (fun rest => Or.elim rest (fun v => False.elim (v h5)) (fun rest => Or.elim rest (fun v => False.elim (v h0)) (fun rest => False.elim rest)))
  have c416 : clause a [-3,6] := by
    apply Classical.byContradiction
    intro denied
    have v0 : a 3 := Classical.byContradiction (fun hv => denied (Or.inl hv))
    have v1 : ¬ a 6 := fun hv => denied (Or.inr (Or.inl hv))
    have h0 : a 9 := Or.elim c379 (fun v => False.elim (v v0)) (fun rest => Or.elim rest (fun v => False.elim (v1 v)) (fun rest => Or.elim rest (fun v => v) (fun rest => False.elim rest)))
    have h1 : a 8 := Or.elim c408 (fun v => v) (fun rest => Or.elim rest (fun v => False.elim (v v0)) (fun rest => Or.elim rest (fun v => False.elim (v1 v)) (fun rest => False.elim rest)))
    have h2 : ¬ a 7 := Or.elim c12 (fun v => v) (fun rest => Or.elim rest (fun v => False.elim (v h1)) (fun rest => Or.elim rest (fun v => False.elim (v h0)) (fun rest => False.elim rest)))
    have h3 : a 5 := Or.elim c415 (fun v => v) (fun rest => Or.elim rest (fun v => False.elim (v1 v)) (fun rest => False.elim rest))
    have h4 : a 4 := Or.elim c6 (fun v => v) (fun rest => Or.elim rest (fun v => False.elim (v h3)) (fun rest => Or.elim rest (fun v => False.elim (v1 v)) (fun rest => False.elim rest)))
    have h5 : ¬ a 2 := Or.elim c20 (fun v => v) (fun rest => Or.elim rest (fun v => False.elim (v h3)) (fun rest => Or.elim rest (fun v => False.elim (v h1)) (fun rest => False.elim rest)))
    have h6 : a 1 := Or.elim c14 (fun v => v) (fun rest => Or.elim rest (fun v => False.elim (v h4)) (fun rest => Or.elim rest (fun v => False.elim (h2 v)) (fun rest => False.elim rest)))
    exact Or.elim c3 (fun v => False.elim (v h6)) (fun rest => Or.elim rest (fun v => False.elim (h5 v)) (fun rest => Or.elim rest (fun v => False.elim (v v0)) (fun rest => False.elim rest)))
  have c417 : clause a [6] := by
    apply Classical.byContradiction
    intro denied
    have v0 : ¬ a 6 := fun hv => denied (Or.inl hv)
    have h0 : a 3 := Or.elim c414 (fun v => v) (fun rest => Or.elim rest (fun v => False.elim (v0 v)) (fun rest => False.elim rest))
    exact Or.elim c416 (fun v => False.elim (v h0)) (fun rest => Or.elim rest (fun v => False.elim (v0 v)) (fun rest => False.elim rest))
  have c418 : clause a [-5,-8,-3] := by
    apply Classical.byContradiction
    intro denied
    have v0 : a 5 := Classical.byContradiction (fun hv => denied (Or.inl hv))
    have v1 : a 8 := Classical.byContradiction (fun hv => denied (Or.inr (Or.inl hv)))
    have v2 : a 3 := Classical.byContradiction (fun hv => denied (Or.inr (Or.inr (Or.inl hv))))
    have h0 : a 6 := Or.elim c417 (fun v => v) (fun rest => False.elim rest)
    have h1 : ¬ a 9 := Or.elim c380 (fun v => False.elim (v v2)) (fun rest => Or.elim rest (fun v => False.elim (v h0)) (fun rest => Or.elim rest (fun v => v) (fun rest => False.elim rest)))
    have h2 : a 7 := Or.elim c10 (fun v => v) (fun rest => Or.elim rest (fun v => False.elim (v v1)) (fun rest => Or.elim rest (fun v => False.elim (h1 v)) (fun rest => False.elim rest)))
    have h3 : ¬ a 4 := Or.elim c8 (fun v => v) (fun rest => Or.elim rest (fun v => False.elim (v v0)) (fun rest => Or.elim rest (fun v => False.elim (v h0)) (fun rest => False.elim rest)))
    have h4 : ¬ a 2 := Or.elim c20 (fun v => v) (fun rest => Or.elim rest (fun v => False.elim (v v0)) (fun rest => Or.elim rest (fun v => False.elim (v v1)) (fun rest => False.elim rest)))
    have h5 : a 1 := Or.elim c13 (fun v => v) (fun rest => Or.elim rest (fun v => False.elim (h3 v)) (fun rest => Or.elim rest (fun v => False.elim (v h2)) (fun rest => False.elim rest)))
    exact Or.elim c3 (fun v => False.elim (v h5)) (fun rest => Or.elim rest (fun v => False.elim (h4 v)) (fun rest => Or.elim rest (fun v => False.elim (v v2)) (fun rest => False.elim rest)))
  have c419 : clause a [-8,-3] := by
    apply Classical.byContradiction
    intro denied
    have v0 : a 8 := Classical.byContradiction (fun hv => denied (Or.inl hv))
    have v1 : a 3 := Classical.byContradiction (fun hv => denied (Or.inr (Or.inl hv)))
    have h0 : a 6 := Or.elim c417 (fun v => v) (fun rest => False.elim rest)
    have h1 : ¬ a 9 := Or.elim c380 (fun v => False.elim (v v1)) (fun rest => Or.elim rest (fun v => False.elim (v h0)) (fun rest => Or.elim rest (fun v => v) (fun rest => False.elim rest)))
    have h2 : a 7 := Or.elim c10 (fun v => v) (fun rest => Or.elim rest (fun v => False.elim (v v0)) (fun rest => Or.elim rest (fun v => False.elim (h1 v)) (fun rest => False.elim rest)))
    have h3 : ¬ a 5 := Or.elim c418 (fun v => v) (fun rest => Or.elim rest (fun v => False.elim (v v0)) (fun rest => Or.elim rest (fun v => False.elim (v v1)) (fun rest => False.elim rest)))
    have h4 : a 4 := Or.elim c5 (fun v => v) (fun rest => Or.elim rest (fun v => False.elim (h3 v)) (fun rest => Or.elim rest (fun v => False.elim (v h0)) (fun rest => False.elim rest)))
    have h5 : a 2 := Or.elim c17 (fun v => v) (fun rest => Or.elim rest (fun v => False.elim (h3 v)) (fun rest => Or.elim rest (fun v => False.elim (v v0)) (fun rest => False.elim rest)))
    have h6 : ¬ a 1 := Or.elim c16 (fun v => v) (fun rest => Or.elim rest (fun v => False.elim (v h4)) (fun rest => Or.elim rest (fun v => False.elim (v h2)) (fun rest => False.elim rest)))
    exact Or.elim c2 (fun v => False.elim (h6 v)) (fun rest => Or.elim rest (fun v => False.elim (v h5)) (fun rest => Or.elim rest (fun v => False.elim (v v1)) (fun rest => False.elim rest)))
  have c420 : clause a [5,-3] := by
    apply Classical.byContradiction
    intro denied
    have v0 : ¬ a 5 := fun hv => denied (Or.inl hv)
    have v1 : a 3 := Classical.byContradiction (fun hv => denied (Or.inr (Or.inl hv)))
    have h0 : a 6 := Or.elim c417 (fun v => v) (fun rest => False.elim rest)
    have h1 : ¬ a 9 := Or.elim c380 (fun v => False.elim (v v1)) (fun rest => Or.elim rest (fun v => False.elim (v h0)) (fun rest => Or.elim rest (fun v => v) (fun rest => False.elim rest)))
    have h2 : ¬ a 8 := Or.elim c419 (fun v => v) (fun rest => Or.elim rest (fun v => False.elim (v v1)) (fun rest => False.elim rest))
    have h3 : ¬ a 7 := Or.elim c11 (fun v => v) (fun rest => Or.elim rest (fun v => False.elim (h2 v)) (fun rest => Or.elim rest (fun v => False.elim (h1 v)) (fun rest => False.elim rest)))
    have h4 : a 4 := Or.elim c5 (fun v => v) (fun rest => Or.elim rest (fun v => False.elim (v0 v)) (fun rest => Or.elim rest (fun v => False.elim (v h0)) (fun rest => False.elim rest)))
    have h5 : ¬ a 2 := Or.elim c19 (fun v => v) (fun rest => Or.elim rest (fun v => False.elim (v0 v)) (fun rest => Or.elim rest (fun v => False.elim (h2 v)) (fun rest => False.elim rest)))
    have h6 : a 1 := Or.elim c14 (fun v => v) (fun rest => Or.elim rest (fun v => False.elim (v h4)) (fun rest => Or.elim rest (fun v => False.elim (h3 v)) (fun rest => False.elim rest)))
    exact Or.elim c3 (fun v => False.elim (v h6)) (fun rest => Or.elim rest (fun v => False.elim (h5 v)) (fun rest => Or.elim rest (fun v => False.elim (v v1)) (fun rest => False.elim rest)))
  have c421 : clause a [-3] := by
    apply Classical.byContradiction
    intro denied
    have v0 : a 3 := Classical.byContradiction (fun hv => denied (Or.inl hv))
    have h0 : a 6 := Or.elim c417 (fun v => v) (fun rest => False.elim rest)
    have h1 : ¬ a 9 := Or.elim c380 (fun v => False.elim (v v0)) (fun rest => Or.elim rest (fun v => False.elim (v h0)) (fun rest => Or.elim rest (fun v => v) (fun rest => False.elim rest)))
    have h2 : ¬ a 8 := Or.elim c419 (fun v => v) (fun rest => Or.elim rest (fun v => False.elim (v v0)) (fun rest => False.elim rest))
    have h3 : ¬ a 7 := Or.elim c11 (fun v => v) (fun rest => Or.elim rest (fun v => False.elim (h2 v)) (fun rest => Or.elim rest (fun v => False.elim (h1 v)) (fun rest => False.elim rest)))
    have h4 : a 5 := Or.elim c420 (fun v => v) (fun rest => Or.elim rest (fun v => False.elim (v v0)) (fun rest => False.elim rest))
    have h5 : ¬ a 4 := Or.elim c8 (fun v => v) (fun rest => Or.elim rest (fun v => False.elim (v h4)) (fun rest => Or.elim rest (fun v => False.elim (v h0)) (fun rest => False.elim rest)))
    have h6 : a 2 := Or.elim c18 (fun v => v) (fun rest => Or.elim rest (fun v => False.elim (v h4)) (fun rest => Or.elim rest (fun v => False.elim (h2 v)) (fun rest => False.elim rest)))
    have h7 : ¬ a 1 := Or.elim c15 (fun v => v) (fun rest => Or.elim rest (fun v => False.elim (h5 v)) (fun rest => Or.elim rest (fun v => False.elim (h3 v)) (fun rest => False.elim rest)))
    exact Or.elim c2 (fun v => False.elim (h7 v)) (fun rest => Or.elim rest (fun v => False.elim (v h6)) (fun rest => Or.elim rest (fun v => False.elim (v v0)) (fun rest => False.elim rest)))
  have c423 : clause a [9] := by
    apply Classical.byContradiction
    intro denied
    have v0 : ¬ a 9 := fun hv => denied (Or.inl hv)
    have h0 : ¬ a 3 := Or.elim c421 (fun v => v) (fun rest => False.elim rest)
    have h1 : a 6 := Or.elim c417 (fun v => v) (fun rest => False.elim rest)
    exact Or.elim c22 (fun v => False.elim (h0 v)) (fun rest => Or.elim rest (fun v => False.elim (v h1)) (fun rest => Or.elim rest (fun v => False.elim (v0 v)) (fun rest => False.elim rest)))
  have c424 : clause a [-5,8] := by
    apply Classical.byContradiction
    intro denied
    have v0 : a 5 := Classical.byContradiction (fun hv => denied (Or.inl hv))
    have v1 : ¬ a 8 := fun hv => denied (Or.inr (Or.inl hv))
    have h0 : a 9 := Or.elim c423 (fun v => v) (fun rest => False.elim rest)
    have h1 : a 6 := Or.elim c417 (fun v => v) (fun rest => False.elim rest)
    have h2 : ¬ a 3 := Or.elim c421 (fun v => v) (fun rest => False.elim rest)
    have h3 : a 7 := Or.elim c9 (fun v => v) (fun rest => Or.elim rest (fun v => False.elim (v1 v)) (fun rest => Or.elim rest (fun v => False.elim (v h0)) (fun rest => False.elim rest)))
    have h4 : ¬ a 4 := Or.elim c8 (fun v => v) (fun rest => Or.elim rest (fun v => False.elim (v v0)) (fun rest => Or.elim rest (fun v => False.elim (v h1)) (fun rest => False.elim rest)))
    have h5 : a 2 := Or.elim c18 (fun v => v) (fun rest => Or.elim rest (fun v => False.elim (v v0)) (fun rest => Or.elim rest (fun v => False.elim (v1 v)) (fun rest => False.elim rest)))
    have h6 : a 1 := Or.elim c13 (fun v => v) (fun rest => Or.elim rest (fun v => False.elim (h4 v)) (fun rest => Or.elim rest (fun v => False.elim (v h3)) (fun rest => False.elim rest)))
    exact Or.elim c4 (fun v => False.elim (v h6)) (fun rest => Or.elim rest (fun v => False.elim (v h5)) (fun rest => Or.elim rest (fun v => False.elim (h2 v)) (fun rest => False.elim rest)))
  have c425 : clause a [8] := by
    apply Classical.byContradiction
    intro denied
    have v0 : ¬ a 8 := fun hv => denied (Or.inl hv)
    have h0 : a 9 := Or.elim c423 (fun v => v) (fun rest => False.elim rest)
    have h1 : a 6 := Or.elim c417 (fun v => v) (fun rest => False.elim rest)
    have h2 : ¬ a 3 := Or.elim c421 (fun v => v) (fun rest => False.elim rest)
    have h3 : a 7 := Or.elim c9 (fun v => v) (fun rest => Or.elim rest (fun v => False.elim (v0 v)) (fun rest => Or.elim rest (fun v => False.elim (v h0)) (fun rest => False.elim rest)))
    have h4 : ¬ a 5 := Or.elim c424 (fun v => v) (fun rest => Or.elim rest (fun v => False.elim (v0 v)) (fun rest => False.elim rest))
    have h5 : a 4 := Or.elim c5 (fun v => v) (fun rest => Or.elim rest (fun v => False.elim (h4 v)) (fun rest => Or.elim rest (fun v => False.elim (v h1)) (fun rest => False.elim rest)))
    have h6 : ¬ a 2 := Or.elim c19 (fun v => v) (fun rest => Or.elim rest (fun v => False.elim (h4 v)) (fun rest => Or.elim rest (fun v => False.elim (v0 v)) (fun rest => False.elim rest)))
    have h7 : ¬ a 1 := Or.elim c16 (fun v => v) (fun rest => Or.elim rest (fun v => False.elim (v h5)) (fun rest => Or.elim rest (fun v => False.elim (v h3)) (fun rest => False.elim rest)))
    exact Or.elim c1 (fun v => False.elim (h7 v)) (fun rest => Or.elim rest (fun v => False.elim (h6 v)) (fun rest => Or.elim rest (fun v => False.elim (h2 v)) (fun rest => False.elim rest)))
  have c426 : clause a [-7] := by
    apply Classical.byContradiction
    intro denied
    have v0 : a 7 := Classical.byContradiction (fun hv => denied (Or.inl hv))
    have h0 : a 8 := Or.elim c425 (fun v => v) (fun rest => False.elim rest)
    have h1 : a 9 := Or.elim c423 (fun v => v) (fun rest => False.elim rest)
    exact Or.elim c12 (fun v => False.elim (v v0)) (fun rest => Or.elim rest (fun v => False.elim (v h0)) (fun rest => Or.elim rest (fun v => False.elim (v h1)) (fun rest => False.elim rest)))
  have c427 : clause a [5] := by
    apply Classical.byContradiction
    intro denied
    have v0 : ¬ a 5 := fun hv => denied (Or.inl hv)
    have h0 : a 6 := Or.elim c417 (fun v => v) (fun rest => False.elim rest)
    have h1 : a 8 := Or.elim c425 (fun v => v) (fun rest => False.elim rest)
    have h2 : ¬ a 7 := Or.elim c426 (fun v => v) (fun rest => False.elim rest)
    have h3 : ¬ a 3 := Or.elim c421 (fun v => v) (fun rest => False.elim rest)
    have h4 : a 4 := Or.elim c5 (fun v => v) (fun rest => Or.elim rest (fun v => False.elim (v0 v)) (fun rest => Or.elim rest (fun v => False.elim (v h0)) (fun rest => False.elim rest)))
    have h5 : a 2 := Or.elim c17 (fun v => v) (fun rest => Or.elim rest (fun v => False.elim (v0 v)) (fun rest => Or.elim rest (fun v => False.elim (v h1)) (fun rest => False.elim rest)))
    have h6 : a 1 := Or.elim c14 (fun v => v) (fun rest => Or.elim rest (fun v => False.elim (v h4)) (fun rest => Or.elim rest (fun v => False.elim (h2 v)) (fun rest => False.elim rest)))
    exact Or.elim c4 (fun v => False.elim (v h6)) (fun rest => Or.elim rest (fun v => False.elim (v h5)) (fun rest => Or.elim rest (fun v => False.elim (h3 v)) (fun rest => False.elim rest)))
  have c428 : clause a [-4] := by
    apply Classical.byContradiction
    intro denied
    have v0 : a 4 := Classical.byContradiction (fun hv => denied (Or.inl hv))
    have h0 : a 5 := Or.elim c427 (fun v => v) (fun rest => False.elim rest)
    have h1 : a 6 := Or.elim c417 (fun v => v) (fun rest => False.elim rest)
    exact Or.elim c8 (fun v => False.elim (v v0)) (fun rest => Or.elim rest (fun v => False.elim (v h0)) (fun rest => Or.elim rest (fun v => False.elim (v h1)) (fun rest => False.elim rest)))
  have c429 : clause a [-2] := by
    apply Classical.byContradiction
    intro denied
    have v0 : a 2 := Classical.byContradiction (fun hv => denied (Or.inl hv))
    have h0 : a 5 := Or.elim c427 (fun v => v) (fun rest => False.elim rest)
    have h1 : a 8 := Or.elim c425 (fun v => v) (fun rest => False.elim rest)
    exact Or.elim c20 (fun v => False.elim (v v0)) (fun rest => Or.elim rest (fun v => False.elim (v h0)) (fun rest => Or.elim rest (fun v => False.elim (v h1)) (fun rest => False.elim rest)))
  have c430 : clause a [-1] := by
    apply Classical.byContradiction
    intro denied
    have v0 : a 1 := Classical.byContradiction (fun hv => denied (Or.inl hv))
    have h0 : ¬ a 4 := Or.elim c428 (fun v => v) (fun rest => False.elim rest)
    have h1 : ¬ a 7 := Or.elim c426 (fun v => v) (fun rest => False.elim rest)
    exact Or.elim c15 (fun v => False.elim (v v0)) (fun rest => Or.elim rest (fun v => False.elim (h0 v)) (fun rest => Or.elim rest (fun v => False.elim (h1 v)) (fun rest => False.elim rest)))
  have c431 : clause a [] := by
    have h0 : ¬ a 2 := Or.elim c429 (fun v => v) (fun rest => False.elim rest)
    have h1 : ¬ a 1 := Or.elim c430 (fun v => v) (fun rest => False.elim rest)
    have h2 : ¬ a 3 := Or.elim c421 (fun v => v) (fun rest => False.elim rest)
    exact Or.elim c1 (fun v => False.elim (h1 v)) (fun rest => Or.elim rest (fun v => False.elim (h0 v)) (fun rest => Or.elim rest (fun v => False.elim (h2 v)) (fun rest => False.elim rest)))
  exact c431
#print axioms unsat
