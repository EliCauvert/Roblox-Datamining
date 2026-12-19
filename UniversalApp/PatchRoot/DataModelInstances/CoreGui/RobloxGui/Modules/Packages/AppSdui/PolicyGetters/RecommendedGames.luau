local IsSubjectToDesktopPoliciesModule = require(script:FindFirstAncestor("AppSdui").Parent.PageRuntime.isSubjectToDesktopPolicies)

return function(p1, p2)
	-- upvalues: IsSubjectToDesktopPoliciesModule (copy)
	if IsSubjectToDesktopPoliciesModule() then
		return false
	else
		local RecommendedGames = p1.experiments.policy("RecommendedGames", p2)
		
		return RecommendedGames ~= nil and RecommendedGames
	end
end