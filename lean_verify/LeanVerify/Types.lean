-- Grounded in Moolnivashi-AI (canisters/agent_orchestrator/main.mo, canisters/audit_registry/main.mo, canisters/automation/main.mo, canisters/chain_router/main.mo)
namespace LeanVerify
def moolnivashi_aiQuotaCap : Nat := 10000
def moolnivashi_aiEpochUnit : Nat := 100000
inductive MoolnivashiAiStatus where
  | verified | missingSignature | replayRejected | quotaExceeded
  deriving Repr, DecidableEq
end LeanVerify
