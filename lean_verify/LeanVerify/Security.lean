import LeanVerify.Invariants
namespace LeanVerify
theorem vertexm_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : vertexmMint st amt val = none := by
  simp [vertexmMint, hLock]

theorem vertexm_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * vertexmUnitCostWei) : vertexmMint st amt val = none := by
  unfold vertexmMint
  simp [Nat.not_le_of_lt hUnder]

theorem vertexm_zero_owner_rejected (st : ContractState) :
    vertexmAcceptOwner st 0 = none := by
  simp [vertexmAcceptOwner]
end LeanVerify
