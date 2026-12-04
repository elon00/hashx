import LeanVerify.Transitions
namespace LeanVerify
def hashxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= hashxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
