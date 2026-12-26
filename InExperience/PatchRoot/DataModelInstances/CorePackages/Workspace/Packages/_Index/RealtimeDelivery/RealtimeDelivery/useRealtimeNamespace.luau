-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local RealtimeDelivery = script:FindFirstAncestor("RealtimeDelivery")
local Parent = RealtimeDelivery.Parent
local List = require(Parent.Cryo).List
local ReactModule = require(Parent.React)
local _ = require(RealtimeDelivery.RealtimeTypes)
local UseRobloxEventReceiverModule = require(script.Parent.useRobloxEventReceiver)

return function(p1, p2, p3)
	-- upvalues: UseRobloxEventReceiverModule (copy), ReactModule (copy), List (copy)
	local UseRobloxEventReceiverModuleResult = UseRobloxEventReceiverModule()
	ReactModule.useEffect(function()
		-- upvalues: UseRobloxEventReceiverModuleResult (copy), p1 (copy), p2 (copy)
		local ObserveEventResult = UseRobloxEventReceiverModuleResult:observeEvent(p1, p2)
		
		return function()
			-- upvalues: ObserveEventResult (copy)
			ObserveEventResult:disconnect()
		end
	end, List.join({ p1, UseRobloxEventReceiverModuleResult }, p3))
end