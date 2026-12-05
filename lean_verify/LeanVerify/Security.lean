import LeanVerify.Invariants
namespace LeanVerify
theorem convictx_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : convictx_gateMint st amt val = none := by
  simp [convictx_gateMint, hLock]

theorem convictx_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * convictx_gateUnitCostWei) : convictx_gateMint st amt val = none := by
  unfold convictx_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem convictx_gate_zero_owner_rejected (st : ContractState) :
    convictx_gateAcceptOwner st 0 = none := by
  simp [convictx_gateAcceptOwner]
end LeanVerify
