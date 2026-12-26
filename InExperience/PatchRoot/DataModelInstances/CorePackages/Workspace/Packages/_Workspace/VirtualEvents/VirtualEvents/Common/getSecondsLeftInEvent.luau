-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local VirtualEvents = script:FindFirstAncestor("VirtualEvents")
local _ = require(VirtualEvents.Parent.GraphQLServer)
local GetVirtualEventDatesModule = require(VirtualEvents.Common.getVirtualEventDates)

return function(p1, p2)
	-- upvalues: GetVirtualEventDatesModule (copy)
	local VirtualEventDatesModule = GetVirtualEventDatesModule(p1)
	
	return if p2.UnixTimestamp < VirtualEventDatesModule.startDate.UnixTimestamp then math.huge elseif VirtualEventDatesModule.endDate.UnixTimestamp < p2.UnixTimestamp then 0 else VirtualEventDatesModule.endDate.UnixTimestamp - VirtualEventDatesModule.startDate.UnixTimestamp - (p2.UnixTimestamp - VirtualEventDatesModule.startDate.UnixTimestamp)
end