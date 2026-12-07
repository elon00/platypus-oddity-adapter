import LeanVerify.Invariants
namespace LeanVerify
theorem platypus_oddity_adapter_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : platypus_oddity_adapterMint st amt val = none := by
  simp [platypus_oddity_adapterMint, hLock]

theorem platypus_oddity_adapter_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * platypus_oddity_adapterUnitCostWei) : platypus_oddity_adapterMint st amt val = none := by
  unfold platypus_oddity_adapterMint
  simp [Nat.not_le_of_lt hUnder]

theorem platypus_oddity_adapter_zero_owner_rejected (st : ContractState) :
    platypus_oddity_adapterAcceptOwner st 0 = none := by
  simp [platypus_oddity_adapterAcceptOwner]
end LeanVerify
