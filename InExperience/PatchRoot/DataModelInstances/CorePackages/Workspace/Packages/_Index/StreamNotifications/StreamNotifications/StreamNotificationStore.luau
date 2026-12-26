-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local SignalsModule = require(script:FindFirstAncestor("StreamNotifications").Parent.Signals)
local Signal, Signal2 = SignalsModule.createSignal(false)
local Signal1, Signal2_1 = SignalsModule.createSignal(nil)

return {
	PrimaryBellId = "StreamNotificationPrimaryBell",
	setStreamPresented = Signal2,
	getStreamPresented = Signal,
	getActiveBellId = Signal1,
	setActiveBellId = Signal2_1,
	isBellActive = function(p1, p2, p3, Enabled1, Enabled): boolean
		return if p1 and Enabled ~= false then if p2 == "StreamNotificationPrimaryBell" then Enabled1 == true else p2 == p3 or p2 == nil and Enabled1 == true else false
	end
}