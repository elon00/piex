import LeanVerify.Transitions
namespace LeanVerify
def piexSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= piexMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
