import LeanVerify.Transitions
namespace LeanVerify
def wirezSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= wirezMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
