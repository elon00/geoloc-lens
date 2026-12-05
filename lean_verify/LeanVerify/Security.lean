import LeanVerify.Invariants
namespace LeanVerify
theorem geoloc_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : geoloc_lensMint st amt val = none := by
  simp [geoloc_lensMint, hLock]

theorem geoloc_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * geoloc_lensUnitCostWei) : geoloc_lensMint st amt val = none := by
  unfold geoloc_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem geoloc_lens_zero_owner_rejected (st : ContractState) :
    geoloc_lensAcceptOwner st 0 = none := by
  simp [geoloc_lensAcceptOwner]
end LeanVerify
