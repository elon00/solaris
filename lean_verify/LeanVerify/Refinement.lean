import LeanVerify.Correctness
namespace LeanVerify
def solarisInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (solarisMint solarisInit 2 (2 * solarisUnitCostWei)).isSome = true := by decide
example : solarisMint { solarisInit with locked := 2 } 1 solarisUnitCostWei = none := by decide
example : solarisAcceptOwner solarisInit 0 = none := by decide
end LeanVerify
