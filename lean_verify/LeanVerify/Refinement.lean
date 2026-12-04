import LeanVerify.Correctness
namespace LeanVerify
def hashxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (hashxMint hashxInit 2 (2 * hashxUnitCostWei)).isSome = true := by decide
example : hashxMint { hashxInit with locked := 2 } 1 hashxUnitCostWei = none := by decide
example : hashxAcceptOwner hashxInit 0 = none := by decide
end LeanVerify
