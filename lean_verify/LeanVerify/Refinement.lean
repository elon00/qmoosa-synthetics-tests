import LeanVerify.Correctness
namespace LeanVerify
def qmoosa_synthetics_testsInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (qmoosa_synthetics_testsMint qmoosa_synthetics_testsInit 2 (2 * qmoosa_synthetics_testsUnitCostWei)).isSome = true := by decide
example : qmoosa_synthetics_testsMint { qmoosa_synthetics_testsInit with locked := 2 } 1 qmoosa_synthetics_testsUnitCostWei = none := by decide
example : qmoosa_synthetics_testsAcceptOwner qmoosa_synthetics_testsInit 0 = none := by decide
end LeanVerify
