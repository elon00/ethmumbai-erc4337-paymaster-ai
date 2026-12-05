import LeanVerify.Correctness
namespace LeanVerify
def ethmumbai_erc4337_paymaster_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (ethmumbai_erc4337_paymaster_aiMint ethmumbai_erc4337_paymaster_aiInit 2 (2 * ethmumbai_erc4337_paymaster_aiUnitCostWei)).isSome = true := by decide
example : ethmumbai_erc4337_paymaster_aiMint { ethmumbai_erc4337_paymaster_aiInit with locked := 2 } 1 ethmumbai_erc4337_paymaster_aiUnitCostWei = none := by decide
example : ethmumbai_erc4337_paymaster_aiAcceptOwner ethmumbai_erc4337_paymaster_aiInit 0 = none := by decide
end LeanVerify
