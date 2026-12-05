-- Grounded in defenceledger-ai (src/lib.rs, scripts/rea_inspector.py, scripts/rsi_engine.py, services/__init__.py)
namespace LeanVerify
def defenceledger_aiQuotaCap : Nat := 10000
def defenceledger_aiEpochUnit : Nat := 100000
inductive DefenceledgerAiStatus where
  | verified | missingSignature | replayRejected | quotaExceeded
  deriving Repr, DecidableEq
end LeanVerify
