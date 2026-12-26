-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

return function(Callback, Delay)
	local CurrentTime = 0
	
	return function(...)
		-- upvalues: CurrentTime (ref), Delay (copy), Callback (copy)
		local List = { ... }
		local CurrentTime1 = time()
		CurrentTime = CurrentTime1
		task.delay(Delay, function()
			-- upvalues: CurrentTime (upval), CurrentTime1 (copy), Callback (upval), List (copy)
			if CurrentTime == CurrentTime1 then
				Callback(unpack(List))
			end
		end)
	end
end