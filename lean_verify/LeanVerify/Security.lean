import LeanVerify.Invariants
namespace LeanVerify
theorem maxwell_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : maxwellMint st amt val = none := by
  simp [maxwellMint, hLock]

theorem maxwell_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * maxwellUnitCostWei) : maxwellMint st amt val = none := by
  unfold maxwellMint
  simp [Nat.not_le_of_lt hUnder]

theorem maxwell_zero_owner_rejected (st : ContractState) :
    maxwellAcceptOwner st 0 = none := by
  simp [maxwellAcceptOwner]
end LeanVerify
