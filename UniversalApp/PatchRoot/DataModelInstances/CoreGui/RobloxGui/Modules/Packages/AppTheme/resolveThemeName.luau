local Parent = script:FindFirstAncestor("AppTheme").Parent

return function(p1)
	-- upvalues: Parent (copy)
	if not p1.isSignedIn or p1.shouldSuppressAccountTheme then
		return "Default"
	end
	local AccountKey = if p1.access == "Disabled" or p1.previewKey == nil then if p1.access == "Enabled" then p1.accountKey else nil else p1.previewKey
	
	if AccountKey ~= nil and AccountKey ~= "Default" then
		for _, value in require(Parent.AppThemeKeys.shippedThemeNames) do
			if value == AccountKey then
				return AccountKey
			end
		end
	end
	return if p1.isKids then "Kids" else "Default"
end