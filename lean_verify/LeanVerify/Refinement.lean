import LeanVerify.Correctness
namespace LeanVerify
def cerc20_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (cerc20_lensMint cerc20_lensInit 2 (2 * cerc20_lensUnitCostWei)).isSome = true := by decide
example : cerc20_lensMint { cerc20_lensInit with locked := 2 } 1 cerc20_lensUnitCostWei = none := by decide
example : cerc20_lensAcceptOwner cerc20_lensInit 0 = none := by decide
end LeanVerify
