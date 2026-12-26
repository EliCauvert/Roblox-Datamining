-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

return function(Callback, A: number)
	local DelayedThread = nil
	local Delay = A / 1000
	
	return {
		cancel = function()
			-- upvalues: DelayedThread (ref)
			if DelayedThread then
				task.cancel(DelayedThread)
				DelayedThread = nil
			end
		end,
		call = function(...)
			-- upvalues: DelayedThread (ref), Delay (copy), Callback (copy)
			local List = { ... }
			DelayedThread = task.delay(Delay, function()
				-- upvalues: Callback (upval), List (copy)
				Callback(unpack(List))
			end)
		end
	}
end