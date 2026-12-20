local Parent = script:FindFirstAncestor("Components").Parent.Parent
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)

return TypedReactModule.memo(function(p1)
	-- upvalues: TypedReactModule (copy), FoundationModule (copy)
	local CardCornerRadius = if p1.isContained then p1.cardCornerRadius else 0
	local BackgroundStyle = p1.backgroundStyle
	
	return TypedReactModule.createElement("Frame", {
		[TypedReactModule.Tag] = if p1.testId then `data-testid={p1.testId}` else nil,
		Size = UDim2.new(1, 0, 1, CardCornerRadius),
		ClipsDescendants = true,
		BackgroundColor3 = if BackgroundStyle then BackgroundStyle.Color3 else nil,
		BackgroundTransparency = if BackgroundStyle then BackgroundStyle.Transparency else 1,
		BorderSizePixel = 0,
		ZIndex = -3
	}, {
		Corner = TypedReactModule.createElement("UICorner", { CornerRadius = UDim.new(0, p1.cardCornerRadius) }),
		ThumbnailFrame = TypedReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Size = UDim2.new(1, -2 * p1.imagePadding, 1, -2 * p1.imagePadding - CardCornerRadius),
			Position = UDim2.fromOffset(p1.imagePadding, p1.imagePadding)
		}, {
			Thumbnail = if p1.imageComponent then p1.imageComponent elseif p1.image then TypedReactModule.createElement(FoundationModule.Image, {
				Image = p1.image,
				Size = UDim2.new(1, 0, 1, 0),
				cornerRadius = UDim.new(0, p1.imageCornerRadius)
			}) else nil
		})
	})
end)