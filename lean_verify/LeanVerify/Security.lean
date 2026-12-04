import LeanVerify.Invariants
namespace LeanVerify
theorem solaris_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : solarisMint st amt val = none := by
  simp [solarisMint, hLock]

theorem solaris_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * solarisUnitCostWei) : solarisMint st amt val = none := by
  unfold solarisMint
  simp [Nat.not_le_of_lt hUnder]

theorem solaris_zero_owner_rejected (st : ContractState) :
    solarisAcceptOwner st 0 = none := by
  simp [solarisAcceptOwner]
end LeanVerify
