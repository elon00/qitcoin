import LeanVerify.Correctness
namespace LeanVerify
def qitcoinInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (qitcoinMint qitcoinInit 2 (2 * qitcoinUnitCostWei)).isSome = true := by decide
example : qitcoinMint { qitcoinInit with locked := 2 } 1 qitcoinUnitCostWei = none := by decide
example : qitcoinAcceptOwner qitcoinInit 0 = none := by decide
end LeanVerify
