import LeanVerify.Correctness
namespace LeanVerify
def anvilxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (anvilxMint anvilxInit 2 (2 * anvilxUnitCostWei)).isSome = true := by decide
example : anvilxMint { anvilxInit with locked := 2 } 1 anvilxUnitCostWei = none := by decide
example : anvilxAcceptOwner anvilxInit 0 = none := by decide
end LeanVerify
