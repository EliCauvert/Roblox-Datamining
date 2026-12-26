-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local VirtualEvents = script:FindFirstAncestor("VirtualEvents")
local Enums = require(VirtualEvents.Parent.VirtualEventsState).enums
local _ = require(VirtualEvents.Parent.VirtualEventsState)
local SendEventDeferredModule = require(script.Parent.sendEventDeferred)

return function(p1)
	-- upvalues: SendEventDeferredModule (copy), Enums (copy)
	SendEventDeferredModule(Enums.AnalyticsEvent.VirtualEventRSVP, p1)
end