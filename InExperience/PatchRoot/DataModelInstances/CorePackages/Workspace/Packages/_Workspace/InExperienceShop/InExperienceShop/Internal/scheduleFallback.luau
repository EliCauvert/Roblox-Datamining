-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

return function(Delay, Callback)
	local function guardedCallback()
		-- upvalues: Callback (copy)
		if game:IsLoaded() then
			Callback()
		end
	end
	
	if game:IsLoaded() then
		task.delay(Delay, guardedCallback)
	else
		game.Loaded:Once(function()
			-- upvalues: Delay (copy), guardedCallback (copy)
			task.delay(Delay, guardedCallback)
		end)
	end
end