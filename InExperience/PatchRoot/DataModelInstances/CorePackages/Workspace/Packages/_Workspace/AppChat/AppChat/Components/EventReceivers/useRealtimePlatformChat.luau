-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local RealtimeDeliveryModule = require(script:FindFirstAncestor("AppChat").Parent.RealtimeDelivery)
local _ = require(script.Parent.CommunicationChannelsTypes)

return function(Callback, p1)
	-- upvalues: RealtimeDeliveryModule (copy)
	RealtimeDeliveryModule.useRealtimeNamespace("CommunicationChannels", function(p2)
		-- upvalues: Callback (copy)
		if p2.ChannelVertical == "PlatformChat" then
			Callback(p2)
		end
	end, p1)
end