-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local ConstantsModule = require(script.Parent.Parent.Common.Constants)

return function(Scale, A: number, B: number): number
	-- upvalues: ConstantsModule (copy)
	return (math.max(math.min(A, Scale * ConstantsModule.DESKTOP_MAX_VIEWPORT_FRACTION), B))
end