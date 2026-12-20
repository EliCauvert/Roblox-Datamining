local IsSubjectToDesktopPoliciesModule = require(script.Parent.isSubjectToDesktopPolicies)

return function()
	-- upvalues: IsSubjectToDesktopPoliciesModule (copy)
	return IsSubjectToDesktopPoliciesModule()
end