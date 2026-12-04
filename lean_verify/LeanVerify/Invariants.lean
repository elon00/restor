import LeanVerify.Transitions
namespace LeanVerify
def restorSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= restorMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
