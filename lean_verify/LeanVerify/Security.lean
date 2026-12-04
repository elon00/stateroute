import LeanVerify.Invariants
namespace LeanVerify
theorem stateroute_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : staterouteMint st amt val = none := by
  simp [staterouteMint, hLock]

theorem stateroute_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * staterouteUnitCostWei) : staterouteMint st amt val = none := by
  unfold staterouteMint
  simp [Nat.not_le_of_lt hUnder]

theorem stateroute_zero_owner_rejected (st : ContractState) :
    staterouteAcceptOwner st 0 = none := by
  simp [staterouteAcceptOwner]
end LeanVerify
