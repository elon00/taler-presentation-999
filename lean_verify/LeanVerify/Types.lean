-- Grounded in taler-presentation-999 (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, vite.config.styles.ts)
namespace LeanVerify
def taler_presentation_999UnitCostWei : Nat := 100000
def taler_presentation_999MaxCap : Nat := 10000
def taler_presentation_999Decimals : Nat := 18
inductive TalerPresentation999Err where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
