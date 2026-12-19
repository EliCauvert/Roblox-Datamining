local _ = script:FindFirstAncestor("AppThemeKeys").Parent
local config = {
	light = "Light",
	dark = "Dark",
	systemLight = "System",
	systemDark = "System"
}

return function(p1)
	-- upvalues: config (copy)
	return if type(p1) == "string" then config[p1] else nil
end