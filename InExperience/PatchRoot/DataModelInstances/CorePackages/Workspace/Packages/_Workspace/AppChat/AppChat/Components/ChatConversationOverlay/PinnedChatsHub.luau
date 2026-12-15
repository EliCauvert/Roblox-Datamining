local Parent = script:FindFirstAncestor("AppChat").Parent
local ReactModule = require(Parent.React)
local UseSelectorFunction = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local PinnedChatsHubViewModule = require(script.Parent.PinnedChatsHubView)
local UseKeyboardInsetFunction = require(script.Parent.useKeyboardInset).useKeyboardInset

return function(p1)
	-- upvalues: UseKeyboardInsetFunction (copy), UseSelectorFunction (copy), ReactModule (copy), PinnedChatsHubViewModule (copy)
	local UseKeyboardInsetResult = UseKeyboardInsetFunction()
	local UseSelectorResult = UseSelectorFunction(function(p2)
		return if p2.GlobalGuiInset then p2.GlobalGuiInset.top else 0
	end)
	local UseStateResult, UseStateResult2 = ReactModule.useState(nil)
	
	return ReactModule.createElement(PinnedChatsHubViewModule, {
		isExpanded = p1.isExpanded,
		onToggle = p1.onToggle,
		displayOrder = p1.displayOrder,
		keyboardInset = UseKeyboardInsetResult.keyboardInset,
		topInset = UseSelectorResult,
		dragInputTarget = UseStateResult,
		onDragInputTarget = UseStateResult2
	})
end