local SduiSharedContent = script:FindFirstAncestor("SduiSharedContent")
local Parent = SduiSharedContent.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local SduiCoreSystemModule = require(Parent.SduiCoreSystem)
local UseDropdownChipFocusNavigationModule = require(SduiSharedContent.Components.useDropdownChipFocusNavigation)
local Chip = FoundationModule.Chip
local Menu = FoundationModule.Menu
local ReportUnifiedLoggingActionFunction = SduiCoreSystemModule.reportUnifiedLoggingAction
local config = { actionType = "OpenDropdownChip" }

local function compact(p1)
	local List = {}
	
	for i = 1, table.maxn(p1) do
		if p1[i] ~= nil then
			table.insert(List, p1[i])
		end
	end
	return List
end

local function _(List)
	local v1 = nil
	
	for i, value in List do
		if not value.isDisabled then
			if value.isChecked then
				return i
			end
			v1 = v1 or i
		end
	end
	return v1
end

return ReactModule.memo(function(p2)
	-- upvalues: ReactModule (copy), UseDropdownChipFocusNavigationModule (copy), compact (copy), ReportUnifiedLoggingActionFunction (copy), config (copy), Menu (copy), Chip (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	local UseDropdownChipFocusNavigationModuleResult = UseDropdownChipFocusNavigationModule(UseStateResult2)
	local CloseMenuFunction = UseDropdownChipFocusNavigationModuleResult.closeMenu
	local SetFocusedItemRef = UseDropdownChipFocusNavigationModuleResult.setFocusedItemRef
	local Items = p2.items
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: compact (upval), Items (copy), CloseMenuFunction (copy), SetFocusedItemRef (copy)
		local CompactResult = compact(Items or {})
		local v2 = nil
		local i1 = nil
		
		for i, value in CompactResult do
			if not value.isDisabled then
				if not value.isChecked then
					v2 = v2 or i
					continue
				end
				i1 = i
				local List = {}
				
				for i2, value1 in CompactResult do
					table.insert(List, {
						id = value1.id or tostring(i2),
						text = value1.text,
						isChecked = value1.isChecked,
						isDisabled = value1.isDisabled,
						onActivated = function()
							-- upvalues: CloseMenuFunction (upval), value1 (copy)
							CloseMenuFunction()
							
							if value1.onActivated then
								value1.onActivated()
							end
						end,
						ref = if i2 == i1 then SetFocusedItemRef else nil
					})
				end
				return List
			end
		end
		i1 = v2
	end, { Items, CloseMenuFunction, SetFocusedItemRef })
	local SduiContext = p2.sduiContext
	local AnalyticsContext = p2.analyticsContext
	local v3 = #UseMemoResult > 0
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: v3 (copy), UseStateResult2 (copy), AnalyticsContext (copy), ReportUnifiedLoggingActionFunction (upval), SduiContext (copy), config (upval)
		if not v3 then return end
		UseStateResult2(true)
		
		if AnalyticsContext then
			ReportUnifiedLoggingActionFunction(SduiContext, config, AnalyticsContext)
		end
	end, { v3, SduiContext, AnalyticsContext })
	
	return ReactModule.createElement(Menu, {
		isOpen = UseStateResult,
		items = UseMemoResult,
		onPressedOutside = CloseMenuFunction,
		ref = UseDropdownChipFocusNavigationModuleResult.menuRef,
		LayoutOrder = p2.layoutOrder,
		AnchorPoint = p2.anchorPoint,
		Position = p2.position,
		Visible = p2.visible,
		ZIndex = p2.zIndex
	}, {
		Chip = ReactModule.createElement(Chip, {
			trailing = "chevron-small-down",
			text = p2.text,
			isChecked = p2.isChecked,
			onActivated = if UseStateResult then CloseMenuFunction else UseResult,
			ref = UseDropdownChipFocusNavigationModuleResult.chipRef,
			testId = p2.testId
		})
	})
end)