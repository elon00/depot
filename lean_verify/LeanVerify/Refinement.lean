import LeanVerify.Correctness
namespace LeanVerify
def depotInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (depotMint depotInit 2 (2 * depotUnitCostWei)).isSome = true := by decide
example : depotMint { depotInit with locked := 2 } 1 depotUnitCostWei = none := by decide
example : depotAcceptOwner depotInit 0 = none := by decide
end LeanVerify
