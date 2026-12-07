-- Grounded in lithuania-sovereign-ai (scripts/rea_inspector.py, scripts/rsi_engine.py, src/conway_consensus.py, src/pqc_layer.py)
namespace LeanVerify
def lithuania_sovereign_aiQuotaCap : Nat := 10000
def lithuania_sovereign_aiEpochUnit : Nat := 100000
inductive LithuaniaSovereignAiStatus where
  | verified | missingSignature | replayRejected | quotaExceeded
  deriving Repr, DecidableEq
end LeanVerify
