-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local GetPlatformTargetFunction = require(script:FindFirstAncestor("StreamNotifications").Parent.Analytics).getPlatformTarget

return function(p1)
	-- upvalues: GetPlatformTargetFunction (copy)
	return function(EventContext, EventName, AdditionalArgs)
		-- upvalues: p1 (copy), GetPlatformTargetFunction (upval)
		p1:SendEventDeferred(GetPlatformTargetFunction(), EventContext, EventName, AdditionalArgs)
	end
end