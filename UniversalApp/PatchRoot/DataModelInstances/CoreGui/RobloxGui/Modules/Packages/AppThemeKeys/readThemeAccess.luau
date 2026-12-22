local Parent = script:FindFirstAncestor("AppThemeKeys").Parent
local RuntimeHostModule = require(Parent.Host.RuntimeHost)
local CoreContentThemeNameModule = require(Parent.Host.coreContentThemeName)
local ResolveAppThemesAccessModule = require(script.Parent.resolveAppThemesAccess)

return function(p1, p2)
	-- upvalues: RuntimeHostModule (copy), CoreContentThemeNameModule (copy), ResolveAppThemesAccessModule (copy)
	local RuntimeHost = RuntimeHostModule.getRuntimeHost()
	local DebugKidsAccount = p2.getDebugKidsAccount(p1)
	local IsKids = if DebugKidsAccount == nil then CoreContentThemeNameModule(p1) == "Kids" else DebugKidsAccount
	local DebugPlusSubscriber = p2.getDebugPlusSubscriber(p1)
	local LocalUserResult = RuntimeHost.identity.localUser(p1)
	local HasRobloxSubscription = if DebugPlusSubscriber == nil then LocalUserResult ~= nil and LocalUserResult.hasRobloxSubscription else DebugPlusSubscriber
	local AppThemesAccess = RuntimeHost.experiments.policy("AppThemesAccess", p1)
	
	return {
		access = ResolveAppThemesAccessModule({
			policyAccess = if AppThemesAccess == "Disabled" or AppThemesAccess == "Eligible" or AppThemesAccess == "Enabled" then AppThemesAccess else nil,
			isKids = IsKids,
			hasSubscription = HasRobloxSubscription
		}),
		isKids = IsKids
	}
end