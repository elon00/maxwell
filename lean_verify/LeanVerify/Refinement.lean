import LeanVerify.Correctness
namespace LeanVerify
def maxwellInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (maxwellMint maxwellInit 2 (2 * maxwellUnitCostWei)).isSome = true := by decide
example : maxwellMint { maxwellInit with locked := 2 } 1 maxwellUnitCostWei = none := by decide
example : maxwellAcceptOwner maxwellInit 0 = none := by decide
end LeanVerify
