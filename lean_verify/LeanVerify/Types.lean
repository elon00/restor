-- Grounded in restor (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def restorUnitCostWei : Nat := 1
def restorMaxCap : Nat := 10000
def restorDecimals : Nat := 9
inductive RestorErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
