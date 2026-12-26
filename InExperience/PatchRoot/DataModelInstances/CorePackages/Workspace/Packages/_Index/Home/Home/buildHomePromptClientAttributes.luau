-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

return function(p1)
	local p2 = p1 or game:GetService("AppStorageService")
	local T = {}
	local Success, Result = pcall(p2.GetItem, p2, "KidsAccountHasResetToDefaultTheme")
	
	if Success and typeof(Result) == "string" and Result ~= "" then
		T.KidsAccountHasResetToDefaultTheme = Result
	end
	return T
end