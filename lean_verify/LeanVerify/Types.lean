-- Grounded in validus-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def validus_runUnitCostWei : Nat := 100000
def validus_runMaxCap : Nat := 10000
def validus_runDecimals : Nat := 18
inductive ValidusRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
