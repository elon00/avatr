import LeanVerify.Invariants
namespace LeanVerify
theorem avatr_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : avatrMint st amt val = none := by
  simp [avatrMint, hLock]

theorem avatr_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * avatrUnitCostWei) : avatrMint st amt val = none := by
  unfold avatrMint
  simp [Nat.not_le_of_lt hUnder]

theorem avatr_zero_owner_rejected (st : ContractState) :
    avatrAcceptOwner st 0 = none := by
  simp [avatrAcceptOwner]
end LeanVerify
