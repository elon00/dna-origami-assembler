import LeanVerify.Security
namespace LeanVerify
theorem dna_origami_assembler_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : dna_origami_assemblerMint st amt val = some st') :
    st'.totalSupply <= dna_origami_assemblerMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold dna_origami_assemblerMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem dna_origami_assembler_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : dna_origami_assemblerMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold dna_origami_assemblerMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
