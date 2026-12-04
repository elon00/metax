import LeanVerify.Invariants
namespace LeanVerify
theorem metax_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : metaxMint st amt val = none := by
  simp [metaxMint, hLock]

theorem metax_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * metaxUnitCostWei) : metaxMint st amt val = none := by
  unfold metaxMint
  simp [Nat.not_le_of_lt hUnder]

theorem metax_zero_owner_rejected (st : ContractState) :
    metaxAcceptOwner st 0 = none := by
  simp [metaxAcceptOwner]
end LeanVerify
