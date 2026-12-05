import LeanVerify.Correctness
namespace LeanVerify
def convictx_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (convictx_gateMint convictx_gateInit 2 (2 * convictx_gateUnitCostWei)).isSome = true := by decide
example : convictx_gateMint { convictx_gateInit with locked := 2 } 1 convictx_gateUnitCostWei = none := by decide
example : convictx_gateAcceptOwner convictx_gateInit 0 = none := by decide
end LeanVerify
