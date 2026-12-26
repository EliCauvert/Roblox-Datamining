-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local AppLifecycleObserverService = game:GetService("AppLifecycleObserverService")
local ReactModule = require(script:FindFirstAncestor("GameJoinCard").Parent.React)

return function(Callback, Callback1, p1)
	-- upvalues: AppLifecycleObserverService (copy), ReactModule (copy)
	local p2 = p1 or AppLifecycleObserverService
	ReactModule.useEffect(function()
		-- upvalues: Callback (copy), p2 (copy)
		if Callback == nil then
			return nil
		else
			local OnHideConnection = p2.OnHide:Connect(Callback)
			
			return function()
				-- upvalues: OnHideConnection (copy)
				OnHideConnection:Disconnect()
			end
		end
	end, { Callback, p2 })
	ReactModule.useEffect(function()
		-- upvalues: Callback1 (copy), p2 (copy)
		if Callback1 == nil then
			return nil
		else
			local OnUnhideConnection = p2.OnUnhide:Connect(Callback1)
			
			return function()
				-- upvalues: OnUnhideConnection (copy)
				OnUnhideConnection:Disconnect()
			end
		end
	end, { Callback1, p2 })
end