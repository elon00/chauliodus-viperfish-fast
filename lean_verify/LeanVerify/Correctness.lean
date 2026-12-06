import LeanVerify.Security
namespace LeanVerify
theorem chauliodus_viperfish_fast_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : chauliodus_viperfish_fastMint st amt val = some st') :
    st'.totalSupply <= chauliodus_viperfish_fastMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold chauliodus_viperfish_fastMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem chauliodus_viperfish_fast_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : chauliodus_viperfish_fastMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold chauliodus_viperfish_fastMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
