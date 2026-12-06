import LeanVerify.Correctness
namespace LeanVerify
def dna_origami_assemblerInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (dna_origami_assemblerMint dna_origami_assemblerInit 2 (2 * dna_origami_assemblerUnitCostWei)).isSome = true := by decide
example : dna_origami_assemblerMint { dna_origami_assemblerInit with locked := 2 } 1 dna_origami_assemblerUnitCostWei = none := by decide
example : dna_origami_assemblerAcceptOwner dna_origami_assemblerInit 0 = none := by decide
end LeanVerify
