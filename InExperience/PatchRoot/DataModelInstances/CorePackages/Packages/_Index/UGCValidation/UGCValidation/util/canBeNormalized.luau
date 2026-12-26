-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local FloatEqualsModule = require(script.Parent.Parent.util.floatEquals)

return function(Vector): boolean
	-- upvalues: FloatEqualsModule (copy)
	return not FloatEqualsModule(Vector.X, 0) or (not FloatEqualsModule(Vector.Y, 0) or not FloatEqualsModule(Vector.Z, 0))
end