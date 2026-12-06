import LeanVerify.Transitions
namespace LeanVerify
def perseverance_sample_cacherSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= perseverance_sample_cacherMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
