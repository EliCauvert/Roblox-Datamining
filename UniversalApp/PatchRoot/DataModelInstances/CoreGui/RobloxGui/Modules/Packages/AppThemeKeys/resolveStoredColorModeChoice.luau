local Parent = script:FindFirstAncestor("AppThemeKeys").Parent
local RuntimeHostModule = require(Parent.Host.RuntimeHost)
local ClassifyThemeNameModule = require(script.Parent.classifyThemeName)
local ForcedThemeNameModule = require(script.Parent.forcedThemeName)
local ParseStoredThemeModule = require(script.Parent.parseStoredTheme)
local ResolveDefaultColorModeModule = require(script.Parent.resolveDefaultColorMode)

return function(p1)
	-- upvalues: RuntimeHostModule (copy), Parent (copy), ForcedThemeNameModule (copy), ClassifyThemeNameModule (copy), ParseStoredThemeModule (copy), ResolveDefaultColorModeModule (copy)
	local P0 = p1 or false
	local RuntimeHost = RuntimeHostModule.getRuntimeHost()
	local GetResult = require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get()
	local GetResult1 = require(Parent.DesignTokens.SystemTheme).get()
	local UserIdResult = RuntimeHost.identity.userId(P0)
	local SignInStateResult = RuntimeHost.identity.signInState(P0)
	local ForcedThemeNameModuleResult = ForcedThemeNameModule(RuntimeHost, P0)
	
	if ForcedThemeNameModuleResult ~= nil then
		return ClassifyThemeNameModule(ForcedThemeNameModuleResult)
	elseif UserIdResult == nil then
		return if SignInStateResult == "signedOut" then "Dark" else nil
	elseif not GetResult1.isAvailable() then
		return if ParseStoredThemeModule.parseAuthenticatedTheme(GetResult.getAuthenticatedTheme(P0)) == "light" then "Light" else "Dark"
	else
		local ParseDeviceLevelThemeResult = ParseStoredThemeModule.parseDeviceLevelTheme(GetResult.getDeviceLevelTheme(P0))
		
		if ParseDeviceLevelThemeResult == nil then
			local ResolveDefaultColorModeModuleResult = ResolveDefaultColorModeModule(RuntimeHost, P0)
			
			return if ResolveDefaultColorModeModuleResult == nil then ClassifyThemeNameModule(ParseStoredThemeModule.parseAuthenticatedTheme(GetResult.getAuthenticatedTheme(P0))) or "Light" else ResolveDefaultColorModeModuleResult
		else
			return ClassifyThemeNameModule(ParseDeviceLevelThemeResult) or "Light"
		end
	end
end