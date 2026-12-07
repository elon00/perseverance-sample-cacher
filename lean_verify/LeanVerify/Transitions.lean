import LeanVerify.State
namespace LeanVerify
def perseverance_sample_cacherMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * perseverance_sample_cacherUnitCostWei then none
  else if st.totalSupply + amount > perseverance_sample_cacherMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def perseverance_sample_cacherAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
