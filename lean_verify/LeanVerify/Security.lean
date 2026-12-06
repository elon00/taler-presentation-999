import LeanVerify.Invariants
namespace LeanVerify
theorem taler_presentation_999_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : taler_presentation_999Mint st amt val = none := by
  simp [taler_presentation_999Mint, hLock]

theorem taler_presentation_999_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * taler_presentation_999UnitCostWei) : taler_presentation_999Mint st amt val = none := by
  unfold taler_presentation_999Mint
  simp [Nat.not_le_of_lt hUnder]

theorem taler_presentation_999_zero_owner_rejected (st : ContractState) :
    taler_presentation_999AcceptOwner st 0 = none := by
  simp [taler_presentation_999AcceptOwner]
end LeanVerify
