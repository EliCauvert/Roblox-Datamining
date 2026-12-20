local GetTokensFunction = require(script:FindFirstAncestor("DesignTokens").Parent.Foundation).Utility.getTokens

return function(p1, p2, p3)
	-- upvalues: GetTokensFunction (copy)
	return GetTokensFunction(p1.colorMode, p2, p3, nil, p1.name)
end