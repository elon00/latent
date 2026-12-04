import LeanVerify.Transitions
namespace LeanVerify
def latentSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= latentMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
