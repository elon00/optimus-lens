import LeanVerify.Transitions
namespace LeanVerify
def optimus_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= optimus_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
