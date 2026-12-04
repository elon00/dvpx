import LeanVerify.Invariants
namespace LeanVerify
theorem dvpx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : dvpxMint st amt val = none := by
  simp [dvpxMint, hLock]

theorem dvpx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * dvpxUnitCostWei) : dvpxMint st amt val = none := by
  unfold dvpxMint
  simp [Nat.not_le_of_lt hUnder]

theorem dvpx_zero_owner_rejected (st : ContractState) :
    dvpxAcceptOwner st 0 = none := by
  simp [dvpxAcceptOwner]
end LeanVerify
