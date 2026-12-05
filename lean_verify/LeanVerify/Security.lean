import LeanVerify.Invariants
namespace LeanVerify
theorem wirez_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : wirezMint st amt val = none := by
  simp [wirezMint, hLock]

theorem wirez_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * wirezUnitCostWei) : wirezMint st amt val = none := by
  unfold wirezMint
  simp [Nat.not_le_of_lt hUnder]

theorem wirez_zero_owner_rejected (st : ContractState) :
    wirezAcceptOwner st 0 = none := by
  simp [wirezAcceptOwner]
end LeanVerify
