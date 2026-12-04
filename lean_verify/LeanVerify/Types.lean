-- Grounded in solaris (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def solarisUnitCostWei : Nat := 100000
def solarisMaxCap : Nat := 10000
def solarisDecimals : Nat := 18
inductive SolarisErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
