import LeanVerify.Transitions
namespace LeanVerify
def vertexmSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= vertexmMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
