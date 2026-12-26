-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local ReactModule = require(script:FindFirstAncestor("ProfileShareLinks").Parent.React)
local InitializeProfileShareLinksAnalyticsModule = require(script.Parent.initializeProfileShareLinksAnalytics)

return function()
	-- upvalues: ReactModule (copy), InitializeProfileShareLinksAnalyticsModule (copy)
	return ReactModule.useMemo(function()
		-- upvalues: InitializeProfileShareLinksAnalyticsModule (upval)
		return InitializeProfileShareLinksAnalyticsModule()
	end, {})
end