import LeanVerify.Invariants
namespace LeanVerify
theorem latent_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : latentMint st amt val = none := by
  simp [latentMint, hLock]

theorem latent_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * latentUnitCostWei) : latentMint st amt val = none := by
  unfold latentMint
  simp [Nat.not_le_of_lt hUnder]

theorem latent_zero_owner_rejected (st : ContractState) :
    latentAcceptOwner st 0 = none := by
  simp [latentAcceptOwner]
end LeanVerify
