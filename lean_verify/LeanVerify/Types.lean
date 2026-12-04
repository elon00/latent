-- Grounded in latent (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def latentUnitCostWei : Nat := 1
def latentMaxCap : Nat := 10000
def latentDecimals : Nat := 9
inductive LatentErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
