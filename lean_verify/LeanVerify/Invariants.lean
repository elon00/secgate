import LeanVerify.Transitions
namespace LeanVerify
def secgateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= secgateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
