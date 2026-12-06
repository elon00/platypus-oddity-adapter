import LeanVerify.Correctness
namespace LeanVerify
def platypus_oddity_adapterInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (platypus_oddity_adapterMint platypus_oddity_adapterInit 2 (2 * platypus_oddity_adapterUnitCostWei)).isSome = true := by decide
example : platypus_oddity_adapterMint { platypus_oddity_adapterInit with locked := 2 } 1 platypus_oddity_adapterUnitCostWei = none := by decide
example : platypus_oddity_adapterAcceptOwner platypus_oddity_adapterInit 0 = none := by decide
end LeanVerify
