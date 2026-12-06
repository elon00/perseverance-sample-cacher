import LeanVerify.Security
namespace LeanVerify
theorem perseverance_sample_cacher_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : perseverance_sample_cacherMint st amt val = some st') :
    st'.totalSupply <= perseverance_sample_cacherMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold perseverance_sample_cacherMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem perseverance_sample_cacher_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : perseverance_sample_cacherMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold perseverance_sample_cacherMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
