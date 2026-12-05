import LeanVerify.Transitions
namespace LeanVerify
def satxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= satxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
