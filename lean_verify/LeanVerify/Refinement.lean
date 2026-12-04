import LeanVerify.Correctness
namespace LeanVerify
def dvpxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (dvpxMint dvpxInit 2 (2 * dvpxUnitCostWei)).isSome = true := by decide
example : dvpxMint { dvpxInit with locked := 2 } 1 dvpxUnitCostWei = none := by decide
example : dvpxAcceptOwner dvpxInit 0 = none := by decide
end LeanVerify
