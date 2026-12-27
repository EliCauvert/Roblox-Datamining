local IsSubjectToDesktopPoliciesFunction = require(script:FindFirstAncestor("SocialCards").Parent.SharedFlags).isSubjectToDesktopPolicies

return function(): boolean
	-- upvalues: IsSubjectToDesktopPoliciesFunction (copy)
	return game.GameId > 0 and not IsSubjectToDesktopPoliciesFunction()
end