import LeanVerify.Transitions
namespace LeanVerify
def validus_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= validus_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
