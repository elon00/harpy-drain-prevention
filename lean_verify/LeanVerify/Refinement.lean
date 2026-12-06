import LeanVerify.Correctness
namespace LeanVerify
def harpy_drain_preventionInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (harpy_drain_preventionMint harpy_drain_preventionInit 2 (2 * harpy_drain_preventionUnitCostWei)).isSome = true := by decide
example : harpy_drain_preventionMint { harpy_drain_preventionInit with locked := 2 } 1 harpy_drain_preventionUnitCostWei = none := by decide
example : harpy_drain_preventionAcceptOwner harpy_drain_preventionInit 0 = none := by decide
end LeanVerify
