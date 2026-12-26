-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local ReactModule = require(script:FindFirstAncestor("RealtimeDelivery").Parent.React)
local UseRobloxEventReceiverModule = require(script.Parent.useRobloxEventReceiver)

return function()
	-- upvalues: UseRobloxEventReceiverModule (copy), ReactModule (copy)
	local UseRobloxEventReceiverModuleResult = UseRobloxEventReceiverModule()
	local UseStateResult, UseStateResult2 = ReactModule.useState(Enum.ConnectionState.Connected)
	ReactModule.useEffect(function()
		-- upvalues: UseRobloxEventReceiverModuleResult (copy), UseStateResult2 (copy)
		local SignalR = UseRobloxEventReceiverModuleResult:observeEvent("signalR", function(p1)
			-- upvalues: UseStateResult2 (upval)
			UseStateResult2(p1)
		end)
		
		return function()
			-- upvalues: SignalR (copy)
			SignalR:disconnect()
		end
	end, { UseRobloxEventReceiverModuleResult })
	
	return UseStateResult
end