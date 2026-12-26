-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local TModule = require(script.Parent.Parent.Parent.t)

return (TModule.intersection(TModule.Vector2, function(Vector)
	if Vector.X < 0 or Vector.Y < 0 then
		return false, ("each component of the Vector2 must be >= 0; component values are: %d, %d"):format(Vector.X, Vector.Y)
	else
		return true
	end
end))