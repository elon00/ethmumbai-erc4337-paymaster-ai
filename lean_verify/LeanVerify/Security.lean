import LeanVerify.Invariants
namespace LeanVerify
theorem ethmumbai_erc4337_paymaster_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : ethmumbai_erc4337_paymaster_aiMint st amt val = none := by
  simp [ethmumbai_erc4337_paymaster_aiMint, hLock]

theorem ethmumbai_erc4337_paymaster_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * ethmumbai_erc4337_paymaster_aiUnitCostWei) : ethmumbai_erc4337_paymaster_aiMint st amt val = none := by
  unfold ethmumbai_erc4337_paymaster_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem ethmumbai_erc4337_paymaster_ai_zero_owner_rejected (st : ContractState) :
    ethmumbai_erc4337_paymaster_aiAcceptOwner st 0 = none := by
  simp [ethmumbai_erc4337_paymaster_aiAcceptOwner]
end LeanVerify
