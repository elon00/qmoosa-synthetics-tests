import LeanVerify.Transitions
namespace LeanVerify
def qmoosa_synthetics_testsSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= qmoosa_synthetics_testsMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
