-- Grounded in metax (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def metaxUnitCostWei : Nat := 1
def metaxMaxCap : Nat := 10000
def metaxDecimals : Nat := 9
inductive MetaxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
