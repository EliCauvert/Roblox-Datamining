-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

return function(Delay, Callback)
	local Flag = false
	
	return function(...)
		-- upvalues: Flag (ref), Delay (copy), Callback (copy)
		if Flag then return end
		Flag = true
		task.delay(Delay, function()
			-- upvalues: Flag (upval)
			Flag = false
		end)
		
		return Callback(...)
	end
end