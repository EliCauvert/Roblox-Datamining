local ReactModule = require(script:FindFirstAncestor("AppChat").Parent.React)
local PinnedChatsHubViewModule = require(script.Parent.PinnedChatsHubView)
local UseKeyboardInsetFunction = require(script.Parent.useKeyboardInset).useKeyboardInset
local UseTopInsetFunction = require(script.Parent.useTopInset).useTopInset

return function(p1)
	-- upvalues: UseKeyboardInsetFunction (copy), UseTopInsetFunction (copy), ReactModule (copy), PinnedChatsHubViewModule (copy)
	local UseKeyboardInsetResult = UseKeyboardInsetFunction()
	local UseTopInsetResult = UseTopInsetFunction()
	local UseStateResult, UseStateResult2 = ReactModule.useState(nil)
	
	return ReactModule.createElement(PinnedChatsHubViewModule, {
		isExpanded = p1.isExpanded,
		onToggle = p1.onToggle,
		displayOrder = p1.displayOrder,
		keyboardInset = UseKeyboardInsetResult.keyboardInset,
		topInset = UseTopInsetResult,
		dragInputTarget = UseStateResult,
		onDragInputTarget = UseStateResult2
	})
end