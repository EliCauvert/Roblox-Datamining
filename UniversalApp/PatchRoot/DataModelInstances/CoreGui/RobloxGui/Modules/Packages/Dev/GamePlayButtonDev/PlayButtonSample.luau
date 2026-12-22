local Parent = script:FindFirstAncestor("GamePlayButtonDev").Parent.Parent
local _ = Parent.GamePlayButton.Components.PlayButton
local ConstantGetterModule = require(Parent.Dev.PageRuntimeDev.constantGetter)

local function noop() end

return function()
	-- upvalues: ConstantGetterModule (copy), noop (copy)
	return {
		forcePicker = ConstantGetterModule(nil),
		state = ConstantGetterModule("Playable"),
		primary = ConstantGetterModule({
			text = "Play",
			icon = "play",
			buttonVariant = "Emphasis",
			isDisabled = false,
			isLoading = false,
			isIconOnly = false,
			shouldShowSkeleton = false,
			isSquads = false,
			isSquadsMenuDisabled = false,
			isHidden = false
		}),
		secondary = ConstantGetterModule(nil),
		isCompact = ConstantGetterModule(false),
		layout = ConstantGetterModule({
			width = nil,
			widthGaps = 0,
			isFill = true,
			childFillBehavior = "Fill",
			buttonSize = "Medium",
			position = nil,
			layoutOrder = nil
		}),
		tooltip = ConstantGetterModule(nil),
		onActivated = noop,
		onTooltipClose = noop,
		onSecondaryActivated = noop,
		onSquadsMenuActivated = noop,
		onPressTarget = function(_) end
	}
end