-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

return function(Str: string): string
	return if typeof(Str) == "string" and Str:find("^.+://") then Str else `rbxassetid://{Str}`
end