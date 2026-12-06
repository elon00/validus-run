import LeanVerify.Invariants
namespace LeanVerify
theorem validus_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : validus_runMint st amt val = none := by
  simp [validus_runMint, hLock]

theorem validus_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * validus_runUnitCostWei) : validus_runMint st amt val = none := by
  unfold validus_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem validus_run_zero_owner_rejected (st : ContractState) :
    validus_runAcceptOwner st 0 = none := by
  simp [validus_runAcceptOwner]
end LeanVerify
