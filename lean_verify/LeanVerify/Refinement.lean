import LeanVerify.Correctness
namespace LeanVerify
def titleInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (titleMint titleInit 2 (2 * titleUnitCostWei)).isSome = true := by decide
example : titleMint { titleInit with locked := 2 } 1 titleUnitCostWei = none := by decide
example : titleAcceptOwner titleInit 0 = none := by decide
end LeanVerify
