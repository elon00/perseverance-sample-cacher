import LeanVerify.Correctness
namespace LeanVerify
def perseverance_sample_cacherInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (perseverance_sample_cacherMint perseverance_sample_cacherInit 2 (2 * perseverance_sample_cacherUnitCostWei)).isSome = true := by decide
example : perseverance_sample_cacherMint { perseverance_sample_cacherInit with locked := 2 } 1 perseverance_sample_cacherUnitCostWei = none := by decide
example : perseverance_sample_cacherAcceptOwner perseverance_sample_cacherInit 0 = none := by decide
end LeanVerify
