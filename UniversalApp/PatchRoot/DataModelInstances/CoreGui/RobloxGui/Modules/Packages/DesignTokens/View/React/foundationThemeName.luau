local ThemeName = require(script:FindFirstAncestor("DesignTokens").Parent.Foundation).Enums.ThemeName

return function(p1)
	-- upvalues: ThemeName (copy)
	for _, value in ThemeName do
		if value == p1 then
			return value
		end
	end
	return ThemeName.Default
end