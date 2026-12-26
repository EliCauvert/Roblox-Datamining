-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local BindableEventQueueModule = require(script.Parent.bindableEventQueue)

return function(Signal)
	-- upvalues: BindableEventQueueModule (copy)
	return function(Callback)
		-- upvalues: Signal (copy), BindableEventQueueModule (upval)
		return function(...)
			-- upvalues: Callback (copy), Signal (upval), BindableEventQueueModule (upval)
			local CallbackResult = Callback(...)
			
			if Signal:GetAttribute("isConnected") == true then
				Signal:Fire(CallbackResult)
			else
				BindableEventQueueModule:add(CallbackResult)
			end
		end
	end
end