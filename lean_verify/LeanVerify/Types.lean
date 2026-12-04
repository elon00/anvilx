-- Grounded in anvilx (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def anvilxUnitCostWei : Nat := 100000
def anvilxMaxCap : Nat := 10000
def anvilxDecimals : Nat := 18
inductive AnvilxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
