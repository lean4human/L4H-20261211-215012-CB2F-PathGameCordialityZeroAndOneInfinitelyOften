import Mathlib

def wishpool_target_prop : Prop :=
  let gameCordiality (n : Nat) : Nat :=
    let edges := Finset.range (n - 1)
    let discrepancy (admirable : Finset Nat) : Nat :=
      let ones := (edges.filter (fun i =>
        (i ∈ admirable ∧ i + 1 ∉ admirable) ∨
        (i ∉ admirable ∧ i + 1 ∈ admirable))).card
      let zeros := edges.card - ones
      Int.natAbs ((ones : Int) - zeros)
    let minimax : Nat → Finset Nat → Finset Nat → Bool → Nat :=
      Nat.rec (motive := fun _ => Finset Nat → Finset Nat → Bool → Nat)
        (fun _ admirable _ => discrepancy admirable)
        (fun _ previous unused admirable admirableTurn =>
          if empty : unused = ∅ then
            discrepancy admirable
          else
            let available := Finset.nonempty_iff_ne_empty.mpr empty
            if admirableTurn = true then
              (unused.image (fun v =>
                previous (unused.erase v) (insert v admirable) false)).min'
                (Finset.image_nonempty.mpr available)
            else
              (unused.image (fun v =>
                previous (unused.erase v) admirable true)).max'
                (Finset.image_nonempty.mpr available))
    minimax n (Finset.range n) ∅ true
  (∀ bound : Nat, ∃ n : Nat, bound < n ∧ gameCordiality n = 0) ∧
  (∀ bound : Nat, ∃ n : Nat, bound < n ∧ gameCordiality n = 1)
