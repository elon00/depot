import LeanVerify.Transitions
namespace LeanVerify
def depotSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= depotMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
