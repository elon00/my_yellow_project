import LeanVerify.Transitions
namespace LeanVerify
def my_yellow_projectSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= my_yellow_projectMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
