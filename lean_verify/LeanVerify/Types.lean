-- Grounded in blockm (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def blockmUnitCostWei : Nat := 1
def blockmMaxCap : Nat := 10000
def blockmDecimals : Nat := 9
inductive BlockmErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
