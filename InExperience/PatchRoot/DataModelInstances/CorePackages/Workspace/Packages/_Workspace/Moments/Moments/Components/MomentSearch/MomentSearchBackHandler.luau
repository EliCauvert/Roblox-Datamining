-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Callback = nil

return {
	register = function(Callback1)
		-- upvalues: Callback (ref)
		local function handler()
			-- upvalues: Callback1 (copy)
			Callback1()
		end
		
		Callback = handler
		
		return function()
			-- upvalues: Callback (upval), handler (copy)
			if Callback == handler then
				Callback = nil
			end
		end
	end,
	tryHandle = function(): boolean
		-- upvalues: Callback (ref)
		if Callback == nil then
			return false
		else
			Callback()
			
			return true
		end
	end
}