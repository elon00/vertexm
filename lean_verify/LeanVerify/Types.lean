-- Grounded in vertexm (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def vertexmUnitCostWei : Nat := 1
def vertexmMaxCap : Nat := 10000
def vertexmDecimals : Nat := 9
inductive VertexmErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
