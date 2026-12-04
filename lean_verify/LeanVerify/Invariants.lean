import LeanVerify.Transitions
namespace LeanVerify
def ingotSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= ingotMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
