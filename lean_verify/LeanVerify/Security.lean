import LeanVerify.Invariants
namespace LeanVerify
theorem flash_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : flashMint st amt val = none := by
  simp [flashMint, hLock]

theorem flash_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * flashUnitCostWei) : flashMint st amt val = none := by
  unfold flashMint
  simp [Nat.not_le_of_lt hUnder]

theorem flash_zero_owner_rejected (st : ContractState) :
    flashAcceptOwner st 0 = none := by
  simp [flashAcceptOwner]
end LeanVerify
