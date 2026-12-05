import LeanVerify.Correctness
namespace LeanVerify
def satxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (satxMint satxInit 2 (2 * satxUnitCostWei)).isSome = true := by decide
example : satxMint { satxInit with locked := 2 } 1 satxUnitCostWei = none := by decide
example : satxAcceptOwner satxInit 0 = none := by decide
end LeanVerify
