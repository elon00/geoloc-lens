-- Grounded in geoloc-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def geoloc_lensUnitCostWei : Nat := 100000
def geoloc_lensMaxCap : Nat := 10000
def geoloc_lensDecimals : Nat := 18
inductive GeolocLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
