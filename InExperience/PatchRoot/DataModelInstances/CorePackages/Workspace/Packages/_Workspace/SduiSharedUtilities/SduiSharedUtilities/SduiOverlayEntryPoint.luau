-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local SduiSharedUtilities = script:FindFirstAncestor("SduiSharedUtilities")
local ReactModule = require(SduiSharedUtilities.Parent.React)
local SduiFeatureEntryPointModule = require(SduiSharedUtilities.SduiFeatureEntryPoint)

return function(p1)
	-- upvalues: ReactModule (copy), SduiFeatureEntryPointModule (copy)
	return ReactModule.createElement(SduiFeatureEntryPointModule, {
		shouldDisplayLoading = false,
		shouldDisplayError = false,
		configKey = p1.configKey,
		identifier = p1.identifier,
		appPage = p1.appPage or "Unknown"
	})
end