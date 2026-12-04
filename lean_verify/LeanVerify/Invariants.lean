import LeanVerify.Transitions
namespace LeanVerify
def metaxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= metaxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
