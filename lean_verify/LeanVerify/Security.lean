import LeanVerify.Invariants
namespace LeanVerify
theorem somatosensory_touch_array_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : somatosensory_touch_arrayMint st amt val = none := by
  simp [somatosensory_touch_arrayMint, hLock]

theorem somatosensory_touch_array_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * somatosensory_touch_arrayUnitCostWei) : somatosensory_touch_arrayMint st amt val = none := by
  unfold somatosensory_touch_arrayMint
  simp [Nat.not_le_of_lt hUnder]

theorem somatosensory_touch_array_zero_owner_rejected (st : ContractState) :
    somatosensory_touch_arrayAcceptOwner st 0 = none := by
  simp [somatosensory_touch_arrayAcceptOwner]
end LeanVerify
