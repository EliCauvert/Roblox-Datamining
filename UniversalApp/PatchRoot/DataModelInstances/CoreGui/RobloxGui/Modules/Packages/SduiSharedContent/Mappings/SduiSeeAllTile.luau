local ImageSetPropsModule = require(script:FindFirstAncestor("SduiSharedContent").Parent.Tile.imageSetProps)

local function doNothing() end

return table.freeze({
	inputs = function(p1, p2)
		-- upvalues: doNothing (copy), ImageSetPropsModule (copy)
		local PropsResult = p1.props(p2)
		local Icon = PropsResult.icon
		
		return {
			layoutOrder = PropsResult.layoutOrder,
			size = PropsResult.size,
			onActivated = PropsResult.onActivated or doNothing,
			title = PropsResult.title,
			icon = if Icon == nil then nil else ImageSetPropsModule(Icon)
		}
	end
})