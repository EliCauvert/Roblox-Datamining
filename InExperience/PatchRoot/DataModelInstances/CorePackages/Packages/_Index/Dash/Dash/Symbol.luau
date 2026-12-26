-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Symbol = require(script.Parent.class)("Symbol", function(Name)
	return { name = Name }
end)

function Symbol.toString(p1): string
	return ("Symbol(%s)"):format(p1.name)
end

return Symbol