import LeanVerify.Correctness
namespace LeanVerify
def taler_presentation_999Init : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (taler_presentation_999Mint taler_presentation_999Init 2 (2 * taler_presentation_999UnitCostWei)).isSome = true := by decide
example : taler_presentation_999Mint { taler_presentation_999Init with locked := 2 } 1 taler_presentation_999UnitCostWei = none := by decide
example : taler_presentation_999AcceptOwner taler_presentation_999Init 0 = none := by decide
end LeanVerify
