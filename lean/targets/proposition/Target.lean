import Mathlib

-- Index zero represents F_1, and index one represents F_2.
inductive OrderedZeckendorfMove : List Nat → List Nat → Prop where
  | merge (leftPart rightPart : List Nat) (i : Nat) :
      OrderedZeckendorfMove (leftPart ++ [i, i + 1] ++ rightPart)
        (leftPart ++ [i + 2] ++ rightPart)
  | mergeOnes (leftPart rightPart : List Nat) :
      OrderedZeckendorfMove (leftPart ++ [0, 0] ++ rightPart) (leftPart ++ [1] ++ rightPart)
  | split (leftPart rightPart : List Nat) (i : Nat) :
      OrderedZeckendorfMove (leftPart ++ [i + 2, i + 2] ++ rightPart)
        (leftPart ++ [i, i + 3] ++ rightPart)
  | splitTwos (leftPart rightPart : List Nat) :
      OrderedZeckendorfMove (leftPart ++ [1, 1] ++ rightPart) (leftPart ++ [0, 2] ++ rightPart)
  | switch (leftPart rightPart : List Nat) (i j : Nat) (outOfOrder : j < i) :
      OrderedZeckendorfMove (leftPart ++ [i, j] ++ rightPart) (leftPart ++ [j, i] ++ rightPart)

-- The Boolean is true when Player Two is to move.
inductive OrderedZeckendorfSecondWins : Bool → List Nat → Prop where
  -- The condition holds vacuously when Player One has no legal move.
  | firstTurn (s : List Nat)
      (allMoves : ∀ t, OrderedZeckendorfMove s t → OrderedZeckendorfSecondWins true t) :
      OrderedZeckendorfSecondWins false s
  | secondTurn (s t : List Nat) (legalMove : OrderedZeckendorfMove s t)
      (winningContinuation : OrderedZeckendorfSecondWins false t) :
      OrderedZeckendorfSecondWins true s

def wishpool_target_prop : Prop :=
  ∃ n : Nat, 25 < n ∧ OrderedZeckendorfSecondWins false (List.replicate n 0)
