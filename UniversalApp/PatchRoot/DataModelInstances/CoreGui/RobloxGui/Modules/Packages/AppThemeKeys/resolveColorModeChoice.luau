local RuntimeHostModule = require(script:FindFirstAncestor("AppThemeKeys").Parent.Host.RuntimeHost)
local ForcedThemeNameModule = require(script.Parent.forcedThemeName)
local ResolveStoredColorModeChoiceModule = require(script.Parent.resolveStoredColorModeChoice)

return function(p1)
	-- upvalues: ResolveStoredColorModeChoiceModule (copy), ForcedThemeNameModule (copy), RuntimeHostModule (copy)
	local P0 = p1 or false
	local PageColorModeOverride = require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get().getPageColorModeOverride(P0)
	
	return if PageColorModeOverride == nil or ForcedThemeNameModule(RuntimeHostModule.getRuntimeHost(), P0) ~= nil or PageColorModeOverride ~= "Light" and PageColorModeOverride ~= "Dark" then ResolveStoredColorModeChoiceModule(P0) else PageColorModeOverride
end