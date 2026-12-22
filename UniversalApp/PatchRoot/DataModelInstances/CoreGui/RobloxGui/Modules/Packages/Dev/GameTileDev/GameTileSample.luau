local Parent = script:FindFirstAncestor("GameTileDev").Parent.Parent
local _ = Parent.GameTile.Components.GameTile
local ConstantGetterModule = require(Parent.Dev.PageRuntimeDev.constantGetter)

local function noop() end

local function tileState()
	-- upvalues: noop (copy)
	return {
		insetImage = nil,
		isHovered = false,
		isBottomButtonHovered = false,
		shouldShowHoverState = false,
		textSizeOffset = 0,
		content = {
			titleText = "Crossroads",
			image = "rbxthumb://type=GameIcon&id=1818&w=256&h=256",
			imageAspectRatio = 1,
			titleLines = 2,
			isContained = false,
			isDisabled = false,
			cornerRadius = 8
		},
		rootRef = function(_) end,
		onMouseEnter = noop,
		onMouseLeave = noop,
		onSelectionGained = noop,
		onSelectionLost = noop,
		onGuiStateChanged = function(_) end,
		onActivated = noop,
		onBottomButtonMouseEnter = noop,
		onBottomButtonMouseLeave = noop,
		onGuiObjectChanged = function(_) end
	}
end

return function()
	-- upvalues: ConstantGetterModule (copy), tileState (copy), noop (copy)
	return {
		content = ConstantGetterModule({
			titleText = "Crossroads",
			image = "rbxthumb://type=GameIcon&id=1818&w=256&h=256",
			imageAspectRatio = 1,
			titleLines = 2,
			ratingText = "92%",
			playerCount = 12345,
			ageRatingText = "9+",
			collectionId = "recommended"
		}),
		isHovered = ConstantGetterModule(false),
		isVideoPlaying = ConstantGetterModule(false),
		onVideoCompleted = function() end,
		selection = ConstantGetterModule({
			isSelected = ConstantGetterModule(false),
			selectedGuiObject = ConstantGetterModule(nil)
		}),
		isAgeRatingFooterShown = ConstantGetterModule(false),
		shouldEnableZoomAnimation = ConstantGetterModule(false),
		isReducedMotion = ConstantGetterModule(false),
		tile = ConstantGetterModule((tileState())),
		playButton = ConstantGetterModule(nil),
		hoverStep = ConstantGetterModule(nil),
		attachHoverCta = ConstantGetterModule(nil),
		footerTexts = ConstantGetterModule({
			ageRatingText = "9+",
			ratingText = "92%",
			playerCountText = "12K"
		}),
		isHidden = ConstantGetterModule(false),
		hasFriendInGame = ConstantGetterModule(false),
		shouldUseServerActiveFriendsFooter = ConstantGetterModule(false),
		activeFriendsFooter = ConstantGetterModule(nil),
		overflowMenu = ConstantGetterModule(nil),
		hoverTestId = ConstantGetterModule("game-tile-1818"),
		onMouseEnter = noop,
		onMouseLeave = noop,
		onSelectionGained = noop,
		onSelectionLost = noop,
		onGuiStateChanged = function(_) end,
		onTouchLongPress = noop,
		onActivated = noop,
		onGuiObjectChanged = function(_) end
	}
end