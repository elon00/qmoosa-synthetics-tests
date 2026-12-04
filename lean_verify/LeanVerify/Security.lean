import LeanVerify.Invariants
namespace LeanVerify
theorem qmoosa_synthetics_tests_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : qmoosa_synthetics_testsMint st amt val = none := by
  simp [qmoosa_synthetics_testsMint, hLock]

theorem qmoosa_synthetics_tests_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * qmoosa_synthetics_testsUnitCostWei) : qmoosa_synthetics_testsMint st amt val = none := by
  unfold qmoosa_synthetics_testsMint
  simp [Nat.not_le_of_lt hUnder]

theorem qmoosa_synthetics_tests_zero_owner_rejected (st : ContractState) :
    qmoosa_synthetics_testsAcceptOwner st 0 = none := by
  simp [qmoosa_synthetics_testsAcceptOwner]
end LeanVerify
