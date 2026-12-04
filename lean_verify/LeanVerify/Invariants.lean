import LeanVerify.Transitions
namespace LeanVerify
def blockmSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= blockmMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
