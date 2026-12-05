-- Grounded in title (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def titleUnitCostWei : Nat := 1
def titleMaxCap : Nat := 10000
def titleDecimals : Nat := 9
inductive TitleErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
