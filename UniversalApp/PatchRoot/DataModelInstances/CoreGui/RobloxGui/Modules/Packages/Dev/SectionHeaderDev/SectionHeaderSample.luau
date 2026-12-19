local Parent = script:FindFirstAncestor("SectionHeaderDev").Parent.Parent
local _ = Parent.SectionHeader.Components.SectionHeader
local ConstantGetterModule = require(Parent.Dev.PageRuntimeDev.constantGetter)

return function()
	-- upvalues: ConstantGetterModule (copy)
	return {
		estimatedListHeight = ConstantGetterModule(56),
		content = ConstantGetterModule({
			layoutOrder = 1,
			verticalGap = 4,
			sideGap = 8,
			iconAlign = "Center",
			size = UDim2.new(1, 0, 0, 0),
			automaticSize = Enum.AutomaticSize.Y
		}),
		isTitleInteractable = ConstantGetterModule(false),
		hasInfoIcon = ConstantGetterModule(true),
		infoTooltip = ConstantGetterModule(nil),
		onInfoIconActivated = function(_) end,
		onInfoAnchorRef = function(_) end,
		rootTag = ConstantGetterModule(nil),
		titleRow = ConstantGetterModule({
			text = "Recommended For You",
			gap = 8,
			height = 24,
			textColor = { Transparency = 0, Color3 = Color3.fromRGB(255, 255, 255) },
			fontStyle = { FontSize = 20, LineHeight = 1.2 }
		}),
		subtitleRow = ConstantGetterModule({
			text = "Picked from games you have played",
			gap = 8,
			height = 17,
			textColor = { Transparency = 0, Color3 = Color3.fromRGB(189, 190, 190) },
			fontStyle = { FontSize = 14, LineHeight = 1.2 }
		})
	}
end