import LeanVerify.Transitions
namespace LeanVerify
def dvpxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= dvpxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
