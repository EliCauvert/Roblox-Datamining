local Parent = script:FindFirstAncestor("SduiFoundation").Parent
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)

return TypedReactModule.memo(function(p1)
	-- upvalues: TypedReactModule (copy), FoundationModule (copy)
	return TypedReactModule.createElement(FoundationModule.Image, {
		AnchorPoint = p1.anchorPoint,
		ClipsDescendants = p1.clipsDescendants,
		LayoutOrder = p1.layoutOrder,
		Position = p1.position,
		Size = p1.size,
		onActivated = p1.onActivated,
		Image = p1.image,
		ScaleType = p1.scaleType,
		ResampleMode = p1.resampleMode,
		TileSize = p1.tileSize,
		imageStyle = p1.imageStyle,
		testId = p1.testId,
		tag = p1.tag,
		cursor = p1.cursorType,
		Visible = p1.visible,
		ZIndex = p1.zIndex,
		SizeConstraint = p1.sizeConstraint,
		AutomaticSize = p1.automaticSize,
		aspectRatio = p1.aspectRatio,
		backgroundStyle = p1.backgroundStyle,
		cornerRadius = p1.cornerRadius
	})
end)