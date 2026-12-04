import LeanVerify.Correctness
namespace LeanVerify
def pixelxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (pixelxMint pixelxInit 2 (2 * pixelxUnitCostWei)).isSome = true := by decide
example : pixelxMint { pixelxInit with locked := 2 } 1 pixelxUnitCostWei = none := by decide
example : pixelxAcceptOwner pixelxInit 0 = none := by decide
end LeanVerify
