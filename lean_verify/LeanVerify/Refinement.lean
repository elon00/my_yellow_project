import LeanVerify.Correctness
namespace LeanVerify
def my_yellow_projectInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (my_yellow_projectMint my_yellow_projectInit 2 (2 * my_yellow_projectUnitCostWei)).isSome = true := by decide
example : my_yellow_projectMint { my_yellow_projectInit with locked := 2 } 1 my_yellow_projectUnitCostWei = none := by decide
example : my_yellow_projectAcceptOwner my_yellow_projectInit 0 = none := by decide
end LeanVerify
