import LeanVerify.Correctness
namespace LeanVerify
def vertexmInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (vertexmMint vertexmInit 2 (2 * vertexmUnitCostWei)).isSome = true := by decide
example : vertexmMint { vertexmInit with locked := 2 } 1 vertexmUnitCostWei = none := by decide
example : vertexmAcceptOwner vertexmInit 0 = none := by decide
end LeanVerify
