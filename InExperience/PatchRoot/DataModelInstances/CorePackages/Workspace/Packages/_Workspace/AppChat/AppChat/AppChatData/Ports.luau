-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local NotificationService = game:GetService("NotificationService")
local RobloxEventReceiver = require(script:FindFirstAncestor("AppChat").Parent.RealtimeDelivery).RobloxEventReceiver

return {
	current = {
		http = require(script.createHttpPort)(nil),
		realtime = require(script.createRealtimePort)(function()
			-- upvalues: RobloxEventReceiver (copy), NotificationService (copy)
			return RobloxEventReceiver.new(NotificationService)
		end)
	}
}