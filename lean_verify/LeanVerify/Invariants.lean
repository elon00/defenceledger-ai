import LeanVerify.Transitions
namespace LeanVerify
def defenceledger_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= defenceledger_aiQuotaCap
end LeanVerify
