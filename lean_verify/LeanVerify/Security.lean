import LeanVerify.Invariants
namespace LeanVerify
theorem dna_origami_assembler_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : dna_origami_assemblerMint st amt val = none := by
  simp [dna_origami_assemblerMint, hLock]

theorem dna_origami_assembler_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * dna_origami_assemblerUnitCostWei) : dna_origami_assemblerMint st amt val = none := by
  unfold dna_origami_assemblerMint
  simp [Nat.not_le_of_lt hUnder]

theorem dna_origami_assembler_zero_owner_rejected (st : ContractState) :
    dna_origami_assemblerAcceptOwner st 0 = none := by
  simp [dna_origami_assemblerAcceptOwner]
end LeanVerify
