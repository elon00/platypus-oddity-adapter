-- Grounded in platypus-oddity-adapter (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def platypus_oddity_adapterUnitCostWei : Nat := 100000
def platypus_oddity_adapterMaxCap : Nat := 10000
def platypus_oddity_adapterDecimals : Nat := 18
inductive PlatypusOddityAdapterErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
