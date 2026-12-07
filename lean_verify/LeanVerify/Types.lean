-- Grounded in somatosensory-touch-array (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def somatosensory_touch_arrayUnitCostWei : Nat := 100000
def somatosensory_touch_arrayMaxCap : Nat := 10000
def somatosensory_touch_arrayDecimals : Nat := 18
inductive SomatosensoryTouchArrayErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
