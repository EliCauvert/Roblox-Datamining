local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local _ = require(Parent.SduiCompat)
local FFlagSduiImageAspectRatioConfig = require(Parent.SharedFlags).FFlagSduiImageAspectRatioConfig

return function(p1)
	-- upvalues: FFlagSduiImageAspectRatioConfig (copy), ReactModule (copy), FoundationModule (copy)
	return ReactModule.createElement(FoundationModule.Image, {
		AnchorPoint = p1.anchorPoint,
		AutomaticSize = p1.automaticSize,
		ClipsDescendants = p1.clipsDescendants,
		Image = p1.image,
		LayoutOrder = p1.layoutOrder,
		Position = p1.position,
		ResampleMode = p1.resampleMode,
		ScaleType = p1.scaleType,
		Size = p1.size,
		SizeConstraint = p1.sizeConstraint,
		TileSize = p1.tileSize,
		Visible = p1.visible,
		ZIndex = p1.zIndex,
		aspectRatio = if FFlagSduiImageAspectRatioConfig then ReactModule.useMemo(function()
			-- upvalues: p1 (copy)
			local AspectRatioConfig = p1.aspectRatioConfig
			
			return if AspectRatioConfig and AspectRatioConfig.aspectRatio ~= nil then {
				AspectRatio = AspectRatioConfig.aspectRatio,
				DominantAxis = AspectRatioConfig.dominantAxis,
				AspectType = AspectRatioConfig.aspectType
			} else p1.aspectRatio
		end, { p1.aspectRatioConfig, p1.aspectRatio }) else p1.aspectRatio,
		backgroundStyle = p1.backgroundStyle,
		cornerRadius = p1.cornerRadius,
		cursor = p1.cursorType,
		imageStyle = p1.imageStyle,
		onActivated = p1.onActivated,
		tag = p1.tag,
		testId = p1.testId
	})
end