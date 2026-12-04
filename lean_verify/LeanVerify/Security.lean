import LeanVerify.Invariants
namespace LeanVerify
theorem ingot_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : ingotMint st amt val = none := by
  simp [ingotMint, hLock]

theorem ingot_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * ingotUnitCostWei) : ingotMint st amt val = none := by
  unfold ingotMint
  simp [Nat.not_le_of_lt hUnder]

theorem ingot_zero_owner_rejected (st : ContractState) :
    ingotAcceptOwner st 0 = none := by
  simp [ingotAcceptOwner]
end LeanVerify
