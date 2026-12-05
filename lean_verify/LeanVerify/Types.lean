-- Grounded in convictx-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def convictx_gateUnitCostWei : Nat := 100000
def convictx_gateMaxCap : Nat := 10000
def convictx_gateDecimals : Nat := 18
inductive ConvictxGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
