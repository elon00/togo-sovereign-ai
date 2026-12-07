import LeanVerify.Transitions
namespace LeanVerify
def togo_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= togo_sovereign_aiQuotaCap
end LeanVerify
