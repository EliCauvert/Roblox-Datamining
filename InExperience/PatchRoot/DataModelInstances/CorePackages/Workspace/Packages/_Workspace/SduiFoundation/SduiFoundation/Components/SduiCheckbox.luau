local Parent = script:FindFirstAncestor("SduiFoundation").Parent
local ReactModule = require(Parent.React)
local Checkbox = require(Parent.Foundation).Checkbox

return ReactModule.memo(function(p1)
	-- upvalues: ReactModule (copy), Checkbox (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState(p1.isChecked == true)
	local OnActivatedFunction = p1.onActivated
	
	return ReactModule.createElement(Checkbox, {
		label = p1.label or "",
		hint = p1.hint,
		isChecked = UseStateResult,
		isIndeterminate = p1.isIndeterminate,
		isDisabled = p1.isDisabled,
		onActivated = ReactModule.useCallback(function(IsChecked)
			-- upvalues: UseStateResult2 (copy), OnActivatedFunction (copy)
			UseStateResult2(IsChecked)
			
			if OnActivatedFunction then
				OnActivatedFunction(nil, nil, { isChecked = IsChecked })
			end
		end, { OnActivatedFunction }),
		size = p1.size,
		placement = p1.placement,
		AnchorPoint = p1.anchorPoint,
		Position = p1.position,
		LayoutOrder = p1.layoutOrder,
		ZIndex = p1.zIndex,
		Selectable = p1.selectable,
		testId = p1.testId or "--sdui-checkbox"
	})
end)