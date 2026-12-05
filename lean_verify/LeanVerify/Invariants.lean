import LeanVerify.Transitions
namespace LeanVerify
def convictx_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= convictx_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
