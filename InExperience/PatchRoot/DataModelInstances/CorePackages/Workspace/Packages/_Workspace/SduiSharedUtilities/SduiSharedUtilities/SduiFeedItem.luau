local Parent = script:FindFirstAncestor("SduiSharedUtilities").Parent
local ReactModule = require(Parent.React)
local UseImpressionsTaggerFunction = require(Parent.Impressions).useImpressionsTagger

return ReactModule.memo(function(p1)
	-- upvalues: ReactModule (copy), UseImpressionsTaggerFunction (copy)
	local UseRefResult = ReactModule.useRef(nil)
	local UseResult = ReactModule.useCallback(function(Current)
		-- upvalues: UseRefResult (copy), p1 (copy)
		UseRefResult.current = Current
		
		if type(p1.defaultFocusRef) == "function" then
			p1.defaultFocusRef(Current)
			
			return
		end
		if type(p1.defaultFocusRef) == "table" then
			p1.defaultFocusRef.current = Current
		end
	end, { p1.defaultFocusRef })
	UseImpressionsTaggerFunction(UseRefResult, p1.impressionsTag, p1.index)
	
	return ReactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		SelectionGroup = true,
		ref = UseResult,
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		SelectionBehaviorLeft = p1.selectionBehaviorLeft,
		SelectionBehaviorRight = p1.selectionBehaviorRight,
		LayoutOrder = p1.layoutOrder,
		ZIndex = p1.zIndex
	}, p1.children)
end)