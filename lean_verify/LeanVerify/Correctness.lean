import LeanVerify.Security
namespace LeanVerify
theorem vertexm_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : vertexmMint st amt val = some st') :
    st'.totalSupply <= vertexmMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold vertexmMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem vertexm_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : vertexmMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold vertexmMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
