import LeanVerify.Transitions
namespace LeanVerify
def avatrSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= avatrMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
