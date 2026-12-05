import LeanVerify.Invariants
namespace LeanVerify
theorem cerc20_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : cerc20_lensMint st amt val = none := by
  simp [cerc20_lensMint, hLock]

theorem cerc20_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * cerc20_lensUnitCostWei) : cerc20_lensMint st amt val = none := by
  unfold cerc20_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem cerc20_lens_zero_owner_rejected (st : ContractState) :
    cerc20_lensAcceptOwner st 0 = none := by
  simp [cerc20_lensAcceptOwner]
end LeanVerify
