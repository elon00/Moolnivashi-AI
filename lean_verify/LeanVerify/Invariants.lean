import LeanVerify.Transitions
namespace LeanVerify
def moolnivashi_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= moolnivashi_aiQuotaCap
end LeanVerify
