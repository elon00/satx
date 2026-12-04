import LeanVerify.Invariants
namespace LeanVerify
theorem satx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : satxMint st amt val = none := by
  simp [satxMint, hLock]

theorem satx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * satxUnitCostWei) : satxMint st amt val = none := by
  unfold satxMint
  simp [Nat.not_le_of_lt hUnder]

theorem satx_zero_owner_rejected (st : ContractState) :
    satxAcceptOwner st 0 = none := by
  simp [satxAcceptOwner]
end LeanVerify
