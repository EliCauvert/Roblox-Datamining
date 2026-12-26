-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

return require(script:FindFirstAncestor("Foundation").Parent.Dash).memoize(function(Str: string): boolean
	return Str ~= nil and (Str ~= "" and Str:find("[^%l%d%-]") == nil)
end)