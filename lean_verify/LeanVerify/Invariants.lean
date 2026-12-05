import LeanVerify.Transitions
namespace LeanVerify
def ethmumbai_erc4337_paymaster_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= ethmumbai_erc4337_paymaster_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
