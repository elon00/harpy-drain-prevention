import LeanVerify.Security
namespace LeanVerify
theorem harpy_drain_prevention_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : harpy_drain_preventionMint st amt val = some st') :
    st'.totalSupply <= harpy_drain_preventionMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold harpy_drain_preventionMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem harpy_drain_prevention_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : harpy_drain_preventionMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold harpy_drain_preventionMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
