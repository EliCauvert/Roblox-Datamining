local Parent = script:FindFirstAncestor("AppTheme").Parent
local RuntimeHostModule = require(Parent.Host.RuntimeHost)
local ResolveThemeNameModule = require(script.Parent.resolveThemeName)

return function(p1)
	-- upvalues: RuntimeHostModule (copy), Parent (copy), ResolveThemeNameModule (copy)
	local P0 = p1 or false
	local RuntimeHost = RuntimeHostModule.getRuntimeHost()
	local GetResult = require(Parent.AppThemeKeys.Generated.StateStores.ThemeKeysStateStore).get()
	require(Parent.AppThemeKeys.Generated.StateStores.AccountThemeSyncStateStore).get()
	local v1 = require(Parent.AppThemeKeys.readThemeAccess)(P0, GetResult)
	
	return {
		name = ResolveThemeNameModule({
			accountKey = GetResult.getAccountKey(P0),
			previewKey = GetResult.getPreviewKey(P0),
			shouldSuppressAccountTheme = GetResult.getSuppressAccountTheme(P0),
			isSignedIn = RuntimeHost.identity.userId(P0) ~= nil,
			access = v1.access,
			isKids = v1.isKids
		}),
		colorMode = require(Parent.AppThemeKeys.Generated.StateStores.DrawnColorModeStateStore).get().getColorMode(P0)
	}
end