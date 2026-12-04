-- Grounded in maxwell (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def maxwellUnitCostWei : Nat := 1
def maxwellMaxCap : Nat := 10000
def maxwellDecimals : Nat := 9
inductive MaxwellErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
