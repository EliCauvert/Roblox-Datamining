-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local ReactModule = require(script:FindFirstAncestor("ReactUtils").Parent.React)

return function(p1, Delay)
	-- upvalues: ReactModule (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState(p1)
	ReactModule.useLayoutEffect(function()
		-- upvalues: UseStateResult2 (copy), p1 (copy), Delay (copy)
		local function updateValue() --[[ Line: 11 | Recovered 1 call inlined by the compiler ]]
			-- upvalues: UseStateResult2 (upval), p1 (upval)
			UseStateResult2(p1)
		end
		
		if Delay == nil or Delay == 0 then
			updateValue()
			
			return
		end
		local DelayedThread = task.delay(Delay, updateValue)
		
		return function()
			-- upvalues: DelayedThread (copy)
			task.cancel(DelayedThread)
		end
	end, { p1, Delay })
	
	return UseStateResult
end