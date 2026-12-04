-- Grounded in ingot (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def ingotUnitCostWei : Nat := 1
def ingotMaxCap : Nat := 10000
def ingotDecimals : Nat := 9
inductive IngotErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
