import LeanVerify.Invariants
namespace LeanVerify
theorem chauliodus_viperfish_fast_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : chauliodus_viperfish_fastMint st amt val = none := by
  simp [chauliodus_viperfish_fastMint, hLock]

theorem chauliodus_viperfish_fast_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * chauliodus_viperfish_fastUnitCostWei) : chauliodus_viperfish_fastMint st amt val = none := by
  unfold chauliodus_viperfish_fastMint
  simp [Nat.not_le_of_lt hUnder]

theorem chauliodus_viperfish_fast_zero_owner_rejected (st : ContractState) :
    chauliodus_viperfish_fastAcceptOwner st 0 = none := by
  simp [chauliodus_viperfish_fastAcceptOwner]
end LeanVerify
