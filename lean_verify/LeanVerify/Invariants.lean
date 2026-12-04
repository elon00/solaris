import LeanVerify.Transitions
namespace LeanVerify
def solarisSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= solarisMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
