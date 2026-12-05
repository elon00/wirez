-- Grounded in wirez (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def wirezUnitCostWei : Nat := 1
def wirezMaxCap : Nat := 10000
def wirezDecimals : Nat := 9
inductive WirezErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
