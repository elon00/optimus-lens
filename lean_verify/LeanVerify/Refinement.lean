import LeanVerify.Correctness
namespace LeanVerify
def optimus_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (optimus_lensMint optimus_lensInit 2 (2 * optimus_lensUnitCostWei)).isSome = true := by decide
example : optimus_lensMint { optimus_lensInit with locked := 2 } 1 optimus_lensUnitCostWei = none := by decide
example : optimus_lensAcceptOwner optimus_lensInit 0 = none := by decide
end LeanVerify
