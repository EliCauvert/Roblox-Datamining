-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local String = require(script.Parent.Parent.Parent.LuauPolyfill).String

return function(p1): string
	-- upvalues: String (copy)
	return "\"\\u" .. String.slice("0000" .. string.format("%x", p1), -4):upper() .. "\""
end