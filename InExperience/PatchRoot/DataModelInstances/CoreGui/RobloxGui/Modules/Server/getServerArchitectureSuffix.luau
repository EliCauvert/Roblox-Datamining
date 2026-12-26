-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

return function(p1): string
	local Success, Result = pcall(function()
		-- upvalues: p1 (copy)
		return p1:GetRobloxArchitecture()
	end)
	
	return if Success and type(Result) == "string" and Result ~= "" then "/" .. Result else ""
end