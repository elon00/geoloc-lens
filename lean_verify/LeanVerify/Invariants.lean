import LeanVerify.Transitions
namespace LeanVerify
def geoloc_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= geoloc_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
