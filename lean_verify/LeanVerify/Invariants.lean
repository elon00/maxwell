import LeanVerify.Transitions
namespace LeanVerify
def maxwellSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= maxwellMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
