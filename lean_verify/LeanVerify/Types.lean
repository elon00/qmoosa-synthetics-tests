-- Grounded in qmoosa-synthetics-tests (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, scripts/rea_inspector.py)
namespace LeanVerify
def qmoosa_synthetics_testsUnitCostWei : Nat := 100000
def qmoosa_synthetics_testsMaxCap : Nat := 10000
def qmoosa_synthetics_testsDecimals : Nat := 18
inductive QmoosaSyntheticsTestsErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
