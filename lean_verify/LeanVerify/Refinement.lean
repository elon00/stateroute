import LeanVerify.Correctness
namespace LeanVerify
def staterouteInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (staterouteMint staterouteInit 2 (2 * staterouteUnitCostWei)).isSome = true := by decide
example : staterouteMint { staterouteInit with locked := 2 } 1 staterouteUnitCostWei = none := by decide
example : staterouteAcceptOwner staterouteInit 0 = none := by decide
end LeanVerify
