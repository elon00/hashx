import LeanVerify.Invariants
namespace LeanVerify
theorem hashx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : hashxMint st amt val = none := by
  simp [hashxMint, hLock]

theorem hashx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * hashxUnitCostWei) : hashxMint st amt val = none := by
  unfold hashxMint
  simp [Nat.not_le_of_lt hUnder]

theorem hashx_zero_owner_rejected (st : ContractState) :
    hashxAcceptOwner st 0 = none := by
  simp [hashxAcceptOwner]
end LeanVerify
