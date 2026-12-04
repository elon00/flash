-- Grounded in flash (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def flashUnitCostWei : Nat := 1
def flashMaxCap : Nat := 10000
def flashDecimals : Nat := 9
inductive FlashErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
