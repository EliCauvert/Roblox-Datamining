-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

return function(Callback, p1)
	local DelayedThread = nil
	local Delay = p1 or 0.5
	
	return function(...)
		-- upvalues: DelayedThread (ref), Delay (copy), Callback (copy)
		local List = { ... }
		
		if DelayedThread then
			task.cancel(DelayedThread)
		end
		DelayedThread = task.delay(Delay, function()
			-- upvalues: Callback (upval), List (copy), DelayedThread (upval)
			Callback(unpack(List))
			DelayedThread = nil
		end)
	end
end