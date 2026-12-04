import LeanVerify.Security
namespace LeanVerify
theorem metax_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : metaxMint st amt val = some st') :
    st'.totalSupply <= metaxMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold metaxMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem metax_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : metaxMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold metaxMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
