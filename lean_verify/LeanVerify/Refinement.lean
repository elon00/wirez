import LeanVerify.Correctness
namespace LeanVerify
def wirezInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (wirezMint wirezInit 2 (2 * wirezUnitCostWei)).isSome = true := by decide
example : wirezMint { wirezInit with locked := 2 } 1 wirezUnitCostWei = none := by decide
example : wirezAcceptOwner wirezInit 0 = none := by decide
end LeanVerify
