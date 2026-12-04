import LeanVerify.Invariants
namespace LeanVerify
theorem pixelx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : pixelxMint st amt val = none := by
  simp [pixelxMint, hLock]

theorem pixelx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * pixelxUnitCostWei) : pixelxMint st amt val = none := by
  unfold pixelxMint
  simp [Nat.not_le_of_lt hUnder]

theorem pixelx_zero_owner_rejected (st : ContractState) :
    pixelxAcceptOwner st 0 = none := by
  simp [pixelxAcceptOwner]
end LeanVerify
