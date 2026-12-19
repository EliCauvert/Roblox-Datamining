local Parent = script:FindFirstAncestor("GamePlayButtonDev").Parent.Parent
local _ = Parent.GamePlayButton.Components.PopForcePicker
local ConstantGetterModule = require(Parent.Dev.PageRuntimeDev.constantGetter)

return function()
	-- upvalues: ConstantGetterModule (copy)
	return {
		popover = ConstantGetterModule({
			isOpen = ConstantGetterModule(false),
			onToggle = function() end,
			onClose = function() end,
			onTetheredRef = function(_) end
		}),
		forcedPop = ConstantGetterModule(""),
		isSupported = ConstantGetterModule(true),
		rows = ConstantGetterModule({
			{ popCode = "ORD", rttMs = 28 },
			{ popCode = "IAD", rttMs = 41 },
			{ popCode = "SJC", rttMs = 77 }
		}),
		hasMore = ConstantGetterModule(false),
		shouldShowAll = ConstantGetterModule(false),
		errorText = ConstantGetterModule(nil),
		viewportSize = ConstantGetterModule(Vector2.new(1280, 720)),
		maxHeight = ConstantGetterModule(688),
		onOpenChanged = function(_) end,
		onSelect = function(_): boolean
			return true
		end,
		onToggleShowAll = function() end
	}
end