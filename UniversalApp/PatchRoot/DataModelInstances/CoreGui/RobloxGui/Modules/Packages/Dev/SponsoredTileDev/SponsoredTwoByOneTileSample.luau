local Parent = script:FindFirstAncestor("SponsoredTileDev").Parent.Parent
local ConstantGetterModule = require(Parent.Dev.PageRuntimeDev.constantGetter)
local _ = Parent.SponsoredTile.Components.SponsoredTwoByOneTile

return function()
	-- upvalues: ConstantGetterModule (copy)
	return {
		isShown = ConstantGetterModule(true),
		content = ConstantGetterModule({
			titleText = nil,
			subtitle = nil,
			imageAssetId = nil,
			logoAssetId = nil,
			logoAspectRatio = 1,
			ctaText = nil,
			footnoteText = nil,
			ageRatingText = nil,
			badgeText = nil,
			badgeAnalyticsId = nil,
			selectionOrder = nil,
			thumbnailPlaceId = nil
		}),
		isHidden = ConstantGetterModule(false),
		isHovered = ConstantGetterModule(false),
		isCompactWidth = ConstantGetterModule(false),
		look = ConstantGetterModule({
			logoHeightLandscape = 0.2,
			logoHeightSquare = 0.36,
			gradientStartOpacity = 0.3,
			gradientEndOpacity = 1,
			gradientWidth = 0.5
		}),
		overflowMenu = ConstantGetterModule(nil),
		adViewability = ConstantGetterModule(nil),
		onMouseEnter = function() end,
		onMouseLeave = function() end,
		onSelectionGained = function() end,
		onSelectionLost = function() end,
		rootRef = ConstantGetterModule(function() end),
		onGuiObjectChanged = function() end,
		onGuiStateChanged = function() end,
		onActivated = function() end,
		onCtaActivated = function() end
	}
end