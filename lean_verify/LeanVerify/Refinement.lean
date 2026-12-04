import LeanVerify.Correctness
namespace LeanVerify
def blockmInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (blockmMint blockmInit 2 (2 * blockmUnitCostWei)).isSome = true := by decide
example : blockmMint { blockmInit with locked := 2 } 1 blockmUnitCostWei = none := by decide
example : blockmAcceptOwner blockmInit 0 = none := by decide
end LeanVerify
