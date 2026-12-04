-- Grounded in my_yellow_project (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, server.ts)
namespace LeanVerify
def my_yellow_projectUnitCostWei : Nat := 100000
def my_yellow_projectMaxCap : Nat := 10000
def my_yellow_projectDecimals : Nat := 18
inductive MyYellowProjectErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
