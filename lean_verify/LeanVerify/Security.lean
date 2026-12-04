import LeanVerify.Invariants
namespace LeanVerify
theorem anvilx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : anvilxMint st amt val = none := by
  simp [anvilxMint, hLock]

theorem anvilx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * anvilxUnitCostWei) : anvilxMint st amt val = none := by
  unfold anvilxMint
  simp [Nat.not_le_of_lt hUnder]

theorem anvilx_zero_owner_rejected (st : ContractState) :
    anvilxAcceptOwner st 0 = none := by
  simp [anvilxAcceptOwner]
end LeanVerify
