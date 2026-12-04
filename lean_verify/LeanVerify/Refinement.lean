import LeanVerify.Correctness
namespace LeanVerify
def metaxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (metaxMint metaxInit 2 (2 * metaxUnitCostWei)).isSome = true := by decide
example : metaxMint { metaxInit with locked := 2 } 1 metaxUnitCostWei = none := by decide
example : metaxAcceptOwner metaxInit 0 = none := by decide
end LeanVerify
