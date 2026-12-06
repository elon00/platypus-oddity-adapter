import LeanVerify.Security
namespace LeanVerify
theorem platypus_oddity_adapter_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : platypus_oddity_adapterMint st amt val = some st') :
    st'.totalSupply <= platypus_oddity_adapterMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold platypus_oddity_adapterMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem platypus_oddity_adapter_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : platypus_oddity_adapterMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold platypus_oddity_adapterMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
