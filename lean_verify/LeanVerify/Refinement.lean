import LeanVerify.Correctness
namespace LeanVerify
def ingotInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (ingotMint ingotInit 2 (2 * ingotUnitCostWei)).isSome = true := by decide
example : ingotMint { ingotInit with locked := 2 } 1 ingotUnitCostWei = none := by decide
example : ingotAcceptOwner ingotInit 0 = none := by decide
end LeanVerify
