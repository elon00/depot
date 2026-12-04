import LeanVerify.Invariants
namespace LeanVerify
theorem depot_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : depotMint st amt val = none := by
  simp [depotMint, hLock]

theorem depot_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * depotUnitCostWei) : depotMint st amt val = none := by
  unfold depotMint
  simp [Nat.not_le_of_lt hUnder]

theorem depot_zero_owner_rejected (st : ContractState) :
    depotAcceptOwner st 0 = none := by
  simp [depotAcceptOwner]
end LeanVerify
