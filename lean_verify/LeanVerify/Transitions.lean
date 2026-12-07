import LeanVerify.State
namespace LeanVerify
def chauliodus_viperfish_fastMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * chauliodus_viperfish_fastUnitCostWei then none
  else if st.totalSupply + amount > chauliodus_viperfish_fastMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def chauliodus_viperfish_fastAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
