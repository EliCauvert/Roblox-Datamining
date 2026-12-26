-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local TrimStartModule = require(script.Parent.trimStart)
local TrimEndModule = require(script.Parent.trimEnd)

return function(p1)
	-- upvalues: TrimStartModule (copy), TrimEndModule (copy)
	return TrimStartModule(TrimEndModule(p1))
end