import LeanVerify.Transitions
namespace LeanVerify
def anvilxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= anvilxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
