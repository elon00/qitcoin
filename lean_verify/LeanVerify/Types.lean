-- Grounded in qitcoin (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, agentics/conway_automaton.py)
namespace LeanVerify
def qitcoinUnitCostWei : Nat := 100000
def qitcoinMaxCap : Nat := 10000
def qitcoinDecimals : Nat := 18
inductive QitcoinErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
