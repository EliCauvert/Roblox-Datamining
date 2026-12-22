local Parent = script:FindFirstAncestor("SduiCollectionsDev").Parent.Parent
local _ = Parent.SduiCollections.Components.CollectionCarouselPlaceholder
local ConstantGetterModule = require(Parent.Dev.PageRuntimeDev.constantGetter)
local _Vector2 = Vector2.new(104, 144)

return function()
	-- upvalues: _Vector2 (copy), ConstantGetterModule (copy)
	return {
		backgroundStyle = ConstantGetterModule({ Transparency = 0, Color3 = Color3.fromRGB(57, 59, 61) }),
		cornerRadius = ConstantGetterModule((UDim.new(0, 8))),
		anchorPoint = ConstantGetterModule(nil),
		position = ConstantGetterModule(nil),
		layoutOrder = ConstantGetterModule(nil),
		nodeZIndex = ConstantGetterModule(nil),
		hidesHeader = ConstantGetterModule(false),
		headerWidthFraction = ConstantGetterModule(0.5),
		headerHeight = ConstantGetterModule(56),
		estimatedListHeight = ConstantGetterModule(72 + _Vector2.Y),
		headerToRowGap = ConstantGetterModule(16),
		itemsPerRow = ConstantGetterModule(3),
		itemPlaceholderNode = ConstantGetterModule(nil),
		layout = ConstantGetterModule(ConstantGetterModule({
			gutter = 12,
			isPeekItemVisible = true,
			itemSize = _Vector2
		}))
	}
end