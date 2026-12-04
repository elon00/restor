import LeanVerify.Invariants
namespace LeanVerify
theorem restor_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : restorMint st amt val = none := by
  simp [restorMint, hLock]

theorem restor_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * restorUnitCostWei) : restorMint st amt val = none := by
  unfold restorMint
  simp [Nat.not_le_of_lt hUnder]

theorem restor_zero_owner_rejected (st : ContractState) :
    restorAcceptOwner st 0 = none := by
  simp [restorAcceptOwner]
end LeanVerify
