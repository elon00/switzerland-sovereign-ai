import LeanVerify.Transitions
namespace LeanVerify
def switzerland_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= switzerland_sovereign_aiQuotaCap
end LeanVerify
