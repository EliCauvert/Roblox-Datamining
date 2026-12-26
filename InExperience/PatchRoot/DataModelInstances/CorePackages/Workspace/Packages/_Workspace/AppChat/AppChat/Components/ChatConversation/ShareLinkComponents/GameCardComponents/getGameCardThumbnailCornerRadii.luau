-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local RoundedVariantModule = require(script:FindFirstAncestor("AppChat").Enums.RoundedVariant)
local GetCornerRadiiModule = require(script.Parent.Parent.getCornerRadii)
local Map = {
	[RoundedVariantModule.Top] = { topLeft = true, topRight = true },
	[RoundedVariantModule.TopLeft] = { topLeft = true },
	[RoundedVariantModule.TopRight] = { topRight = true }
}

return function(p1, p2)
	-- upvalues: Map (copy), RoundedVariantModule (copy), GetCornerRadiiModule (copy)
	return GetCornerRadiiModule(Map[p1 or RoundedVariantModule.Top] or Map[RoundedVariantModule.Top], p2)
end