-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local GetCornerRadiiModule = require(script.Parent.Parent.getCornerRadii)

return function(p1, p2, p3)
	-- upvalues: GetCornerRadiiModule (copy)
	return GetCornerRadiiModule({
		topLeft = not (not p1 and p2),
		topRight = not (not p1 and not p2)
	}, p3)
end