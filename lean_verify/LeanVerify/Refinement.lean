import LeanVerify.Correctness
namespace LeanVerify
def chauliodus_viperfish_fastInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (chauliodus_viperfish_fastMint chauliodus_viperfish_fastInit 2 (2 * chauliodus_viperfish_fastUnitCostWei)).isSome = true := by decide
example : chauliodus_viperfish_fastMint { chauliodus_viperfish_fastInit with locked := 2 } 1 chauliodus_viperfish_fastUnitCostWei = none := by decide
example : chauliodus_viperfish_fastAcceptOwner chauliodus_viperfish_fastInit 0 = none := by decide
end LeanVerify
