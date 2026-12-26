-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local ReactModule = require(script:FindFirstAncestor("SocialBlockingModal").Parent.React)
local AnalyticsSetupModule = require(script.Parent.AnalyticsSetup)

return function(InfoForAllEvents)
	-- upvalues: ReactModule (copy), AnalyticsSetupModule (copy)
	return (ReactModule.useMemo(function()
		-- upvalues: AnalyticsSetupModule (upval), InfoForAllEvents (copy)
		return AnalyticsSetupModule({ infoForAllEvents = InfoForAllEvents })
	end, { InfoForAllEvents }))
end