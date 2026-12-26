-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local GetDeepValueModule = require(script.Parent.Parent.Dictionary.getDeepValue)

return function(p1)
	-- upvalues: GetDeepValueModule (copy)
	return function(p2)
		-- upvalues: GetDeepValueModule (upval), p1 (copy)
		return GetDeepValueModule((p2 or {})[p1.layerName] or {}, p1.variantName) or false
	end
end