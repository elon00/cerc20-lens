-- Grounded in cerc20-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def cerc20_lensUnitCostWei : Nat := 100000
def cerc20_lensMaxCap : Nat := 10000
def cerc20_lensDecimals : Nat := 18
inductive Cerc20LensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
