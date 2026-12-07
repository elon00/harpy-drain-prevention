import LeanVerify.Invariants
namespace LeanVerify
theorem harpy_drain_prevention_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : harpy_drain_preventionMint st amt val = none := by
  simp [harpy_drain_preventionMint, hLock]

theorem harpy_drain_prevention_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * harpy_drain_preventionUnitCostWei) : harpy_drain_preventionMint st amt val = none := by
  unfold harpy_drain_preventionMint
  simp [Nat.not_le_of_lt hUnder]

theorem harpy_drain_prevention_zero_owner_rejected (st : ContractState) :
    harpy_drain_preventionAcceptOwner st 0 = none := by
  simp [harpy_drain_preventionAcceptOwner]
end LeanVerify
