-- Grounded in pixelx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def pixelxUnitCostWei : Nat := 1
def pixelxMaxCap : Nat := 10000
def pixelxDecimals : Nat := 9
inductive PixelxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
