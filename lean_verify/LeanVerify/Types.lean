-- Grounded in dna-origami-assembler (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def dna_origami_assemblerUnitCostWei : Nat := 100000
def dna_origami_assemblerMaxCap : Nat := 10000
def dna_origami_assemblerDecimals : Nat := 18
inductive DnaOrigamiAssemblerErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
