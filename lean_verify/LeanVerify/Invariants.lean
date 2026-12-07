import LeanVerify.Transitions
namespace LeanVerify
def mali_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= mali_sovereign_aiQuotaCap
end LeanVerify
