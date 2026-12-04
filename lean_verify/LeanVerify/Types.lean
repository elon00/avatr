-- Grounded in avatr (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def avatrUnitCostWei : Nat := 1
def avatrMaxCap : Nat := 10000
def avatrDecimals : Nat := 9
inductive AvatrErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
