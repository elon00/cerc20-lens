import LeanVerify.Transitions
namespace LeanVerify
def cerc20_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= cerc20_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
