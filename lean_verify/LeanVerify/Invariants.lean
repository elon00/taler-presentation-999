import LeanVerify.Transitions
namespace LeanVerify
def taler_presentation_999SupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= taler_presentation_999MaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
