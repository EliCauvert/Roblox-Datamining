-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local EventIngestService = game:GetService("EventIngestService")
local GetPlatformTargetFunction = require(script.Parent.Parent.Parent.Analytics).getPlatformTarget

return function(EventContext, EventName, p1)
	-- upvalues: EventIngestService (copy), GetPlatformTargetFunction (copy)
	EventIngestService:SendEventDeferred(GetPlatformTargetFunction(), EventContext, EventName, if p1 then p1 else {})
end