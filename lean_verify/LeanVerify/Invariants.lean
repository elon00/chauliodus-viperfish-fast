import LeanVerify.Transitions
namespace LeanVerify
def chauliodus_viperfish_fastSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= chauliodus_viperfish_fastMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
