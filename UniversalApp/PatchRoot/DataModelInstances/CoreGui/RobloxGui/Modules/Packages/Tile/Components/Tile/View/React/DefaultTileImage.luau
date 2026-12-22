local Parent = script:FindFirstAncestor("Components").Parent.Parent
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)

return TypedReactModule.memo(function(p1)
	-- upvalues: TypedReactModule (copy), FoundationModule (copy)
	return TypedReactModule.createElement(FoundationModule.Image, {
		ZIndex = -2,
		backgroundStyle = p1.thumbnailBackgroundStyle,
		Image = p1.image,
		Size = UDim2.new(1, 0, 1, if p1.isContained then p1.cardCornerRadius else 0),
		cornerRadius = UDim.new(0, p1.cardCornerRadius),
		ScaleType = if p1.isContained then Enum.ScaleType.Tile else nil,
		TileSize = if p1.isContained then UDim2.new(1, 0, 1, -p1.cardCornerRadius) else nil
	})
end)