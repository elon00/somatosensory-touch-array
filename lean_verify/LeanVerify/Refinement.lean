import LeanVerify.Correctness
namespace LeanVerify
def somatosensory_touch_arrayInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (somatosensory_touch_arrayMint somatosensory_touch_arrayInit 2 (2 * somatosensory_touch_arrayUnitCostWei)).isSome = true := by decide
example : somatosensory_touch_arrayMint { somatosensory_touch_arrayInit with locked := 2 } 1 somatosensory_touch_arrayUnitCostWei = none := by decide
example : somatosensory_touch_arrayAcceptOwner somatosensory_touch_arrayInit 0 = none := by decide
end LeanVerify
