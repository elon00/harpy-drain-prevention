import LeanVerify.Transitions
namespace LeanVerify
def harpy_drain_preventionSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= harpy_drain_preventionMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
