local Parent = script:FindFirstAncestor("Components").Parent.Parent
local FoundationModule = require(Parent.Foundation)
local TypedFoundationHooksReactModule = require(Parent.TypedFoundationHooksReact.TypedFoundationHooksReact)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactResult = require(Parent.Tile.Components.TileFooter).react()
local IconName = FoundationModule.Enums.IconName
local IconVariant = FoundationModule.Enums.IconVariant

return TypedReactModule.memo(function(p1)
	-- upvalues: TypedFoundationHooksReactModule (copy), TypedReactModule (copy), ReactResult (copy), FoundationModule (copy), IconName (copy), IconVariant (copy)
	local UseTokensResult = TypedFoundationHooksReactModule.useTokens()
	
	if p1.shouldShowAgeRating and p1.ageRatingText ~= nil then
		return TypedReactModule.createElement(ReactResult, {
			testId = "--sdui-game-tile-footer-age-rating",
			leftText = p1.ageRatingText,
			fontStyle = p1.metadataFontStyle
		})
	end
	if p1.hasFriendInGame and p1.activeFriendsFooterComponent ~= nil then
		return p1.activeFriendsFooterComponent
	end
	if p1.useFooterComponentAsDefault or p1.ratingText == nil then
		return p1.footerComponent
	end
	local Default = UseTokensResult.Color.Content.Default
	local RatingText = p1.ratingText
	local Element = TypedReactModule.createElement(FoundationModule.Icon, {
		LayoutOrder = 1,
		name = IconName.ThumbUp,
		variant = IconVariant.Filled,
		size = UseTokensResult.Size.Size_350,
		style = Default
	})
	local Element1 = nil
	local PlayerCountText = nil
	
	if p1.playerCountText ~= nil then
		PlayerCountText = p1.playerCountText
		Element1 = TypedReactModule.createElement(FoundationModule.Icon, {
			LayoutOrder = 3,
			name = IconName.PersonPlay,
			variant = IconVariant.Filled,
			size = UseTokensResult.Size.Size_350,
			style = Default
		})
	end
	return TypedReactModule.createElement(ReactResult, {
		testId = "--sdui-game-tile-footer-rating",
		leftText = RatingText,
		leftIconComponent = Element,
		rightText = PlayerCountText,
		rightIconComponent = Element1,
		fontStyle = p1.metadataFontStyle
	})
end)