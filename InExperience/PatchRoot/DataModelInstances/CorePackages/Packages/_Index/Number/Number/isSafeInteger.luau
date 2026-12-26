-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local IsIntegerModule = require(script.Parent.isInteger)
local MaxSafeIntegerModule = require(script.Parent.MAX_SAFE_INTEGER)

return function(Value: number): boolean
	-- upvalues: IsIntegerModule (copy), MaxSafeIntegerModule (copy)
	return IsIntegerModule(Value) and math.abs(Value) <= MaxSafeIntegerModule
end