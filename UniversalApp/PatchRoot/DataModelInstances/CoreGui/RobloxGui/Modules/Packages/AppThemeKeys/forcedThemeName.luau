local _ = script:FindFirstAncestor("AppThemeKeys").Parent

return function(p1, p2)
	local ForceTheme: string = p1.experiments.policy("ForceTheme", p2)
	
	if type(ForceTheme) == "string" then
		local Lowered = string.lower(ForceTheme)
		
		return if Lowered == "light" or Lowered == "dark" then Lowered else nil
	else
		return nil
	end
end