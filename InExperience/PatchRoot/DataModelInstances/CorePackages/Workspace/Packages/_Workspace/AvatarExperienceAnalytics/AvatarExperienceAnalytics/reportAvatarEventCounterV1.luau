-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local GetAvatarEventCounterNameWithPlatformModule = require(script.Parent.getAvatarEventCounterNameWithPlatform)

return function(p1)
	-- upvalues: GetAvatarEventCounterNameWithPlatformModule (copy), RbxAnalyticsService (copy)
	RbxAnalyticsService:ReportCounter(GetAvatarEventCounterNameWithPlatformModule(p1), 1)
end