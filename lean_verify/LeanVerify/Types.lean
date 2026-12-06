-- Grounded in harpy-drain-prevention (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def harpy_drain_preventionUnitCostWei : Nat := 100000
def harpy_drain_preventionMaxCap : Nat := 10000
def harpy_drain_preventionDecimals : Nat := 18
inductive HarpyDrainPreventionErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
