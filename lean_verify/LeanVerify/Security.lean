import LeanVerify.Invariants
namespace LeanVerify
theorem blockm_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : blockmMint st amt val = none := by
  simp [blockmMint, hLock]

theorem blockm_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * blockmUnitCostWei) : blockmMint st amt val = none := by
  unfold blockmMint
  simp [Nat.not_le_of_lt hUnder]

theorem blockm_zero_owner_rejected (st : ContractState) :
    blockmAcceptOwner st 0 = none := by
  simp [blockmAcceptOwner]
end LeanVerify
