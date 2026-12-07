-- Grounded in chauliodus-viperfish-fast (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def chauliodus_viperfish_fastUnitCostWei : Nat := 100000
def chauliodus_viperfish_fastMaxCap : Nat := 10000
def chauliodus_viperfish_fastDecimals : Nat := 18
inductive ChauliodusViperfishFastErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
