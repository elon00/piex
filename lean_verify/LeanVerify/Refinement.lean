import LeanVerify.Correctness
namespace LeanVerify
def piexInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (piexMint piexInit 2 (2 * piexUnitCostWei)).isSome = true := by decide
example : piexMint { piexInit with locked := 2 } 1 piexUnitCostWei = none := by decide
example : piexAcceptOwner piexInit 0 = none := by decide
end LeanVerify
