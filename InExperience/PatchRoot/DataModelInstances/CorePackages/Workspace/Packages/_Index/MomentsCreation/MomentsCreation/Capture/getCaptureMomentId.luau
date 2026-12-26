-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

return function(p1)
	return if typeof(p1) == "table" then if p1.assetId == nil then if p1.LocalId == nil then nil else `creation:{p1.LocalId}` else `creation:{p1.assetId}` else nil
end