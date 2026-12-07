import LeanVerify.Security
namespace LeanVerify
theorem somatosensory_touch_array_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : somatosensory_touch_arrayMint st amt val = some st') :
    st'.totalSupply <= somatosensory_touch_arrayMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold somatosensory_touch_arrayMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem somatosensory_touch_array_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : somatosensory_touch_arrayMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold somatosensory_touch_arrayMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
