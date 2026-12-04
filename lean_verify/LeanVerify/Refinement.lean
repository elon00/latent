import LeanVerify.Correctness
namespace LeanVerify
def latentInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (latentMint latentInit 2 (2 * latentUnitCostWei)).isSome = true := by decide
example : latentMint { latentInit with locked := 2 } 1 latentUnitCostWei = none := by decide
example : latentAcceptOwner latentInit 0 = none := by decide
end LeanVerify
