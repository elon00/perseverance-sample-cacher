-- Grounded in perseverance-sample-cacher (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def perseverance_sample_cacherUnitCostWei : Nat := 100000
def perseverance_sample_cacherMaxCap : Nat := 10000
def perseverance_sample_cacherDecimals : Nat := 18
inductive PerseveranceSampleCacherErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
