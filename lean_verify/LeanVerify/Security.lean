import LeanVerify.Invariants
namespace LeanVerify
theorem piex_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : piexMint st amt val = none := by
  simp [piexMint, hLock]

theorem piex_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * piexUnitCostWei) : piexMint st amt val = none := by
  unfold piexMint
  simp [Nat.not_le_of_lt hUnder]

theorem piex_zero_owner_rejected (st : ContractState) :
    piexAcceptOwner st 0 = none := by
  simp [piexAcceptOwner]
end LeanVerify
