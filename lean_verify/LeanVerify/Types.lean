-- Grounded in dvpx (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def dvpxUnitCostWei : Nat := 100000
def dvpxMaxCap : Nat := 10000
def dvpxDecimals : Nat := 18
inductive DvpxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
