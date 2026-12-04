-- Grounded in secgate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def secgateUnitCostWei : Nat := 100000
def secgateMaxCap : Nat := 10000
def secgateDecimals : Nat := 18
inductive SecgateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
