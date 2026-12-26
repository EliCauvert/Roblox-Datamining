-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local Enums = require(script:FindFirstAncestor("VirtualEvents").Parent.VirtualEventsState).enums
local SendEventDeferredModule = require(script.Parent.sendEventDeferred)

return function(p1)
	-- upvalues: SendEventDeferredModule (copy), Enums (copy)
	SendEventDeferredModule(Enums.AnalyticsEvent.ShareVirtualEventIconClicked, p1)
end