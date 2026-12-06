import LeanVerify.Transitions
namespace LeanVerify
def greece_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= greece_sovereign_aiQuotaCap
end LeanVerify
