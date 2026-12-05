-- Grounded in stateroute (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def staterouteUnitCostWei : Nat := 100000
def staterouteMaxCap : Nat := 10000
def staterouteDecimals : Nat := 18
inductive StaterouteErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
