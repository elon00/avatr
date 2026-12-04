import LeanVerify.Correctness
namespace LeanVerify
def avatrInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (avatrMint avatrInit 2 (2 * avatrUnitCostWei)).isSome = true := by decide
example : avatrMint { avatrInit with locked := 2 } 1 avatrUnitCostWei = none := by decide
example : avatrAcceptOwner avatrInit 0 = none := by decide
end LeanVerify
