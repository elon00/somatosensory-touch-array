import LeanVerify.Transitions
namespace LeanVerify
def somatosensory_touch_arraySupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= somatosensory_touch_arrayMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
