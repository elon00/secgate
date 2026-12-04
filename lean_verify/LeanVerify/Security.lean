import LeanVerify.Invariants
namespace LeanVerify
theorem secgate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : secgateMint st amt val = none := by
  simp [secgateMint, hLock]

theorem secgate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * secgateUnitCostWei) : secgateMint st amt val = none := by
  unfold secgateMint
  simp [Nat.not_le_of_lt hUnder]

theorem secgate_zero_owner_rejected (st : ContractState) :
    secgateAcceptOwner st 0 = none := by
  simp [secgateAcceptOwner]
end LeanVerify
