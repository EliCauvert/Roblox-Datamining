-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

return function(Delay, Callback)
	task.delay(Delay, function()
		-- upvalues: Callback (copy)
		if game:IsLoaded() then
			Callback()
		end
	end)
end