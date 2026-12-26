-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.7ms ]]

local Parent = script:FindFirstAncestor("Moments").Parent
local NotificationService = game:GetService("NotificationService")
local RealtimeDeliveryModule = require(Parent.RealtimeDelivery)
local Signal, Signal2 = require(Parent.Signals).createSignal(false)
local List = nil
local Methods = {
	onActivityPing = function() end,
	onReconnected = function() end
}
local v1 = nil

local function onActivityEvent(p1)
	-- upvalues: Signal2 (copy), Methods (ref)
	if type(p1) ~= "table" then return end
	if p1.type == "ActivityPending" and p1.surface == "moments" then
		Signal2(true)
		Methods.onActivityPing()
	end
end

local function onConnectionChanged(ConnectionState)
	-- upvalues: v1 (ref), Methods (ref)
	local ConnectionState1 = v1
	v1 = ConnectionState
	
	if ConnectionState == Enum.ConnectionState.Connected and ConnectionState1 ~= nil and ConnectionState1 ~= Enum.ConnectionState.Connected then
		Methods.onReconnected()
	end
end

return {
	subscribe = function(p1, p2)
		-- upvalues: List (ref), Methods (ref), v1 (ref), RealtimeDeliveryModule (copy), NotificationService (copy), onActivityEvent (copy), onConnectionChanged (copy)
		if List == nil then
			Methods = p1 or {
				onActivityPing = function() end,
				onReconnected = function() end
			}
			v1 = nil
			local p3 = p2 or RealtimeDeliveryModule.RobloxEventReceiver.new(NotificationService)
			List = {
				p3:observeEvent("EngagementActivityV1", onActivityEvent),
				p3:observeEvent("signalR", onConnectionChanged)
			}
		end
	end,
	unsubscribe = function()
		-- upvalues: List (ref)
		if List ~= nil then
			for _, Value in List do
				Value:disconnect()
			end
			List = nil
		end
	end,
	getIsActivityPending = Signal,
	clearPendingActivity = function()
		-- upvalues: Signal2 (copy)
		Signal2(false)
	end
}