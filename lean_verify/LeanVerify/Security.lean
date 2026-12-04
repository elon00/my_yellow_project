import LeanVerify.Invariants
namespace LeanVerify
theorem my_yellow_project_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : my_yellow_projectMint st amt val = none := by
  simp [my_yellow_projectMint, hLock]

theorem my_yellow_project_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * my_yellow_projectUnitCostWei) : my_yellow_projectMint st amt val = none := by
  unfold my_yellow_projectMint
  simp [Nat.not_le_of_lt hUnder]

theorem my_yellow_project_zero_owner_rejected (st : ContractState) :
    my_yellow_projectAcceptOwner st 0 = none := by
  simp [my_yellow_projectAcceptOwner]
end LeanVerify
