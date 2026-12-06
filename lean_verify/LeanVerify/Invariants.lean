import LeanVerify.Transitions
namespace LeanVerify
def dna_origami_assemblerSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= dna_origami_assemblerMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
