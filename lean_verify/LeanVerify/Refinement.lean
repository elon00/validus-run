import LeanVerify.Correctness
namespace LeanVerify
def validus_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (validus_runMint validus_runInit 2 (2 * validus_runUnitCostWei)).isSome = true := by decide
example : validus_runMint { validus_runInit with locked := 2 } 1 validus_runUnitCostWei = none := by decide
example : validus_runAcceptOwner validus_runInit 0 = none := by decide
end LeanVerify
