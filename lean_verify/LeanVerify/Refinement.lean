import LeanVerify.Correctness
namespace LeanVerify
def geoloc_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (geoloc_lensMint geoloc_lensInit 2 (2 * geoloc_lensUnitCostWei)).isSome = true := by decide
example : geoloc_lensMint { geoloc_lensInit with locked := 2 } 1 geoloc_lensUnitCostWei = none := by decide
example : geoloc_lensAcceptOwner geoloc_lensInit 0 = none := by decide
end LeanVerify
