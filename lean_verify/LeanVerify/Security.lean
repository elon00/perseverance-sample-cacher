import LeanVerify.Invariants
namespace LeanVerify
theorem perseverance_sample_cacher_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : perseverance_sample_cacherMint st amt val = none := by
  simp [perseverance_sample_cacherMint, hLock]

theorem perseverance_sample_cacher_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * perseverance_sample_cacherUnitCostWei) : perseverance_sample_cacherMint st amt val = none := by
  unfold perseverance_sample_cacherMint
  simp [Nat.not_le_of_lt hUnder]

theorem perseverance_sample_cacher_zero_owner_rejected (st : ContractState) :
    perseverance_sample_cacherAcceptOwner st 0 = none := by
  simp [perseverance_sample_cacherAcceptOwner]
end LeanVerify
