-- Grounded in optimus-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def optimus_lensUnitCostWei : Nat := 100000
def optimus_lensMaxCap : Nat := 10000
def optimus_lensDecimals : Nat := 18
inductive OptimusLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
