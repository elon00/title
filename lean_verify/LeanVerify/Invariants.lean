import LeanVerify.Transitions
namespace LeanVerify
def titleSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= titleMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
