-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.0ms ]]

local Parent = script:FindFirstAncestor("AvatarExperienceCommon").Parent
local ReactModule = require(Parent.React)
local CryoModule = require(Parent.Cryo)
local View = require(Parent.Foundation).View
local RoactGamepadModule = require(Parent.RoactGamepad)
local Focusable = RoactGamepadModule.Focusable
local _ = require(Parent.Dash)
local CheckboxButtonItemModule = require(script.Parent.CheckboxButtonItem)

local function CheckboxGroup(Gui)
	-- upvalues: RoactGamepadModule (copy), ReactModule (copy), Focusable (copy), CheckboxButtonItemModule (copy), View (copy)
	local UseRefCacheResult = RoactGamepadModule.useRefCache()
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(0)
	local UseRefCacheResult1 = RoactGamepadModule.useRefCache()
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: Gui (copy), UseRefCacheResult1 (copy), UseBindingResult2 (copy)
		local Total = 0
		
		for _, Item in Gui.items do
			Total += UseRefCacheResult1[Item.id].current or 0
		end
		UseBindingResult2(Total)
		
		if Gui.onHeightChanged then
			Gui.onHeightChanged(Total)
		end
	end, {
		Gui.items,
		UseRefCacheResult1,
		UseBindingResult2,
		Gui.onHeightChanged
	})
	local Data = {
		layout = ReactModule.createElement("UIListLayout", {
			SortOrder = Enum.SortOrder.LayoutOrder,
			Padding = UDim.new(0, 1)
		})
	}
	
	for LayoutOrder, Item in Gui.items do
		local HasFoundIndex: boolean = if Gui.selectedValue then table.find(Gui.selectedValue, Item.id) ~= nil else false
		local UseRefCacheResultEntry = UseRefCacheResult["defaultChild-" .. LayoutOrder]
		Data["checkboxItem" .. Item.id] = ReactModule.createElement(Focusable[CheckboxButtonItemModule], {
			id = Item.id,
			text = Item.text,
			onActivated = Gui.onActivated,
			isSelected = HasFoundIndex,
			isDisabled = Item.isDisabled,
			layoutOrder = LayoutOrder,
			itemHeight = Gui.itemHeight,
			customView = Item.customView,
			expandedView = Item.expandedView,
			expandedViewHeight = Item.expandedViewHeight,
			useDefaultControlState = Gui.useDefaultControlState,
			hideDivider = Gui.hideDividers or LayoutOrder == #Gui.items,
			ref = UseRefCacheResult[LayoutOrder],
			defaultChildRef = UseRefCacheResultEntry,
			defaultChild = UseRefCacheResultEntry,
			restorePreviousChildFocus = HasFoundIndex,
			NextSelectionUp = if LayoutOrder > 1 then UseRefCacheResult[LayoutOrder - 1] else nil,
			NextSelectionDown = if LayoutOrder < #Gui.items then UseRefCacheResult[LayoutOrder + 1] else nil,
			onHeightChanged = ReactModule.useCallback(function(Current)
				-- upvalues: UseRefCacheResult1 (copy), Item (copy), UseResult (copy)
				UseRefCacheResult1[Item.id].current = Current
				UseResult()
			end, { Item.id, UseRefCacheResult1, UseResult })
		})
	end
	local Enabled: boolean = Gui.items and #Gui.items > 0
	
	return ReactModule.createElement(Enabled and Focusable[View] or View, {
		BackgroundTransparency = 1,
		defaultChild = Enabled and UseRefCacheResult[1] or nil,
		Size = UseBindingResult:map(function(YOffset): UDim2
			return UDim2.new(1, 0, 0, YOffset)
		end),
		LayoutOrder = Gui.layoutOrder,
		NextSelectionLeft = Gui.NextSelectionLeft,
		NextSelectionRight = Gui.NextSelectionRight,
		NextSelectionDown = Gui.NextSelectionDown,
		NextSelectionUp = Gui.NextSelectionUp,
		restorePreviousChildFocus = Enabled or nil,
		ref = Gui.frameRef
	}, Data)
end

return ReactModule.forwardRef(function(p1, FrameRef)
	-- upvalues: ReactModule (copy), CheckboxGroup (copy), CryoModule (copy)
	return ReactModule.createElement(CheckboxGroup, CryoModule.Dictionary.join(p1, { frameRef = FrameRef }))
end)