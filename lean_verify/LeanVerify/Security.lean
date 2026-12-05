import LeanVerify.Invariants
namespace LeanVerify
theorem optimus_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : optimus_lensMint st amt val = none := by
  simp [optimus_lensMint, hLock]

theorem optimus_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * optimus_lensUnitCostWei) : optimus_lensMint st amt val = none := by
  unfold optimus_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem optimus_lens_zero_owner_rejected (st : ContractState) :
    optimus_lensAcceptOwner st 0 = none := by
  simp [optimus_lensAcceptOwner]
end LeanVerify
