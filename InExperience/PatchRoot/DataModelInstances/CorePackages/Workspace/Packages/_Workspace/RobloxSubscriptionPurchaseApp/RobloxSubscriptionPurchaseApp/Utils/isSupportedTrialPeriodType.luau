-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local Flags = { week = true }

return function(Text: string): boolean
	-- upvalues: Flags (copy)
	return Text ~= nil and Flags[string.lower(Text)] == true
end