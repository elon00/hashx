-- Grounded in hashx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def hashxUnitCostWei : Nat := 1
def hashxMaxCap : Nat := 10000
def hashxDecimals : Nat := 9
inductive HashxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
