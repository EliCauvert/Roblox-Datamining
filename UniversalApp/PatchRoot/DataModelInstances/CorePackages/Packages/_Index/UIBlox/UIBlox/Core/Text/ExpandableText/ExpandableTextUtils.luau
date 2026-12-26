-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local GetTextHeightModule = require(script.Parent.Parent.GetTextHeight)

return {
	getExpandableTextHeights = function(p1, p2, p3, Scale)
		-- upvalues: GetTextHeightModule (copy)
		local ScaledBaseSize = p1.BaseSize * p1.Body.RelativeSize
		
		return GetTextHeightModule(p3, p1.Body.Font, ScaledBaseSize, p2), Scale * ScaledBaseSize
	end,
	getCanExpand = function(p1, p2, p3, Scale): boolean
		-- upvalues: GetTextHeightModule (copy)
		local ScaledBaseSize = p1.BaseSize * p1.Body.RelativeSize
		
		return Scale * ScaledBaseSize < GetTextHeightModule(p3, p1.Body.Font, ScaledBaseSize, p2)
	end
}