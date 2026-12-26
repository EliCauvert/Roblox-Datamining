-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

return function(Callback, Delay)
	local Flag = false
	
	return function(...)
		-- upvalues: Flag (ref), Callback (copy), Delay (copy)
		if not Flag then
			Flag = true
			Callback(...)
			task.delay(Delay, function()
				-- upvalues: Flag (upval)
				Flag = false
			end)
		end
	end
end