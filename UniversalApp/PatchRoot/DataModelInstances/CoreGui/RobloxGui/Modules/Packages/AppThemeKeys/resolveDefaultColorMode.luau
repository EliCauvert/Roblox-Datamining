local HostFlagsModule = require(script:FindFirstAncestor("AppThemeKeys").Parent.PlatformFlags.hostFlags)
local AppThemeKeysExperimentsModule = require(script.Parent.Generated.AppThemeKeysExperiments)
local ClassifyThemeNameModule = require(script.Parent.classifyThemeName)

return function(p1, p2)
	-- upvalues: ClassifyThemeNameModule (copy), HostFlagsModule (copy), AppThemeKeysExperimentsModule (copy)
	local ClassifyThemeNameModuleResult = ClassifyThemeNameModule(p1.experiments.policy("DefaultTheme", p2))
	
	if ClassifyThemeNameModuleResult ~= nil then
		return ClassifyThemeNameModuleResult, false
	end
	if HostFlagsModule().FFlagDefaultThemeEnabled then
		local Layer = AppThemeKeysExperimentsModule.DefaultTheme.layer
		local DefaultThemeSelection = p1.experiments.variant(Layer, "DefaultThemeSelection")
		
		if p1.experiments.variant(Layer, "DefaultThemeEnabled") == true and DefaultThemeSelection ~= nil and DefaultThemeSelection ~= "" then
			return if DefaultThemeSelection == "system" then "System" else ClassifyThemeNameModule(DefaultThemeSelection) or "Light", true
		end
	end
	return nil, false
end