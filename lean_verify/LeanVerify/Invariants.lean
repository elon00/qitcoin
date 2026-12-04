import LeanVerify.Transitions
namespace LeanVerify
def qitcoinSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= qitcoinMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
