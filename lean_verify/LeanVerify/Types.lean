-- Grounded in ethmumbai-erc4337-paymaster-ai (contracts/EM4337Protocol.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def ethmumbai_erc4337_paymaster_aiUnitCostWei : Nat := 100000
def ethmumbai_erc4337_paymaster_aiMaxCap : Nat := 10000
def ethmumbai_erc4337_paymaster_aiDecimals : Nat := 9
inductive EthmumbaiErc4337PaymasterAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
