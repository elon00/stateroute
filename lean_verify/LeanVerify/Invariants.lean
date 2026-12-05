import LeanVerify.Transitions
namespace LeanVerify
def staterouteSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= staterouteMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
