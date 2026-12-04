import LeanVerify.Correctness
namespace LeanVerify
def flashInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (flashMint flashInit 2 (2 * flashUnitCostWei)).isSome = true := by decide
example : flashMint { flashInit with locked := 2 } 1 flashUnitCostWei = none := by decide
example : flashAcceptOwner flashInit 0 = none := by decide
end LeanVerify
