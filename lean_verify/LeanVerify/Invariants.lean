import LeanVerify.Transitions
namespace LeanVerify
def pixelxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= pixelxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
