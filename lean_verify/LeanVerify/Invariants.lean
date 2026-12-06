import LeanVerify.Transitions
namespace LeanVerify
def platypus_oddity_adapterSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= platypus_oddity_adapterMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
