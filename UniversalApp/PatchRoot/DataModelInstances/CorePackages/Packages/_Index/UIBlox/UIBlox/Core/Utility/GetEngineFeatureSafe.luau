-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

return function(Name)
	local Success, Result = pcall(function()
		-- upvalues: Name (copy)
		return game:GetEngineFeature(Name)
	end)
	
	return Success and Result
end