import LeanVerify.Invariants
namespace LeanVerify
theorem qitcoin_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : qitcoinMint st amt val = none := by
  simp [qitcoinMint, hLock]

theorem qitcoin_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * qitcoinUnitCostWei) : qitcoinMint st amt val = none := by
  unfold qitcoinMint
  simp [Nat.not_le_of_lt hUnder]

theorem qitcoin_zero_owner_rejected (st : ContractState) :
    qitcoinAcceptOwner st 0 = none := by
  simp [qitcoinAcceptOwner]
end LeanVerify
