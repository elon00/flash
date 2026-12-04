import LeanVerify.Transitions
namespace LeanVerify
def flashSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= flashMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
