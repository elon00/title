import LeanVerify.Invariants
namespace LeanVerify
theorem title_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : titleMint st amt val = none := by
  simp [titleMint, hLock]

theorem title_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * titleUnitCostWei) : titleMint st amt val = none := by
  unfold titleMint
  simp [Nat.not_le_of_lt hUnder]

theorem title_zero_owner_rejected (st : ContractState) :
    titleAcceptOwner st 0 = none := by
  simp [titleAcceptOwner]
end LeanVerify
