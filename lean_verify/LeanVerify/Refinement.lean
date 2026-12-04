import LeanVerify.Correctness
namespace LeanVerify
def secgateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (secgateMint secgateInit 2 (2 * secgateUnitCostWei)).isSome = true := by decide
example : secgateMint { secgateInit with locked := 2 } 1 secgateUnitCostWei = none := by decide
example : secgateAcceptOwner secgateInit 0 = none := by decide
end LeanVerify
