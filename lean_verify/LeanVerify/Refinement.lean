import LeanVerify.Correctness
namespace LeanVerify
def restorInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (restorMint restorInit 2 (2 * restorUnitCostWei)).isSome = true := by decide
example : restorMint { restorInit with locked := 2 } 1 restorUnitCostWei = none := by decide
example : restorAcceptOwner restorInit 0 = none := by decide
end LeanVerify
