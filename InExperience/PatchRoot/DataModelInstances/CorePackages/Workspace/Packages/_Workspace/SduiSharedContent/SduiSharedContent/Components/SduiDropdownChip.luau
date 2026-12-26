-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.8ms ]]

local SduiSharedContent = script:FindFirstAncestor("SduiSharedContent")
local Parent = SduiSharedContent.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local SduiCoreSystemModule = require(Parent.SduiCoreSystem)
local UseDropdownChipFocusNavigationModule = require(SduiSharedContent.Components.useDropdownChipFocusNavigation)
local Chip = FoundationModule.Chip
local Menu = FoundationModule.Menu
local ReportUnifiedLoggingActionFunction = SduiCoreSystemModule.reportUnifiedLoggingAction
local Config = { actionType = "OpenDropdownChip" }

local function compact(p1)
	local List = {}
	
	for i = 1, table.maxn(p1) do
		if p1[i] ~= nil then
			table.insert(List, p1[i])
		end
	end
	return List
end

local function getFocusedItemIndex(List)
	local v1 = nil
	
	for i, Value in List do
		if not Value.isDisabled then
			if Value.isChecked then
				return i
			end
			v1 = v1 or i
		end
	end
	return v1
end

return ReactModule.memo(function(p2)
	-- upvalues: ReactModule (copy), UseDropdownChipFocusNavigationModule (copy), compact (copy), ReportUnifiedLoggingActionFunction (copy), Config (copy), Menu (copy), Chip (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	local UseDropdownChipFocusNavigationModuleResult = UseDropdownChipFocusNavigationModule(UseStateResult2)
	local CloseMenuFunction = UseDropdownChipFocusNavigationModuleResult.closeMenu
	local SetFocusedItemRef = UseDropdownChipFocusNavigationModuleResult.setFocusedItemRef
	local Items = p2.items
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: compact (upval), Items (copy), CloseMenuFunction (copy), SetFocusedItemRef (copy)
		local CompactResult = compact(Items or {})
		local v2 = nil
		local Flag = false
		local i1 = nil
		
		for i, Value in CompactResult do
			if not Value.isDisabled then
				if Value.isChecked then
					i1 = i
					Flag = true
					break
				else
					v2 = v2 or i
				end
			end
		end
		if not Flag then
			i1 = v2
		end
		local List = {}
		
		for i, Value in CompactResult do
			table.insert(List, {
				id = Value.id or tostring(i),
				text = Value.text,
				isChecked = Value.isChecked,
				isDisabled = Value.isDisabled,
				onActivated = function()
					-- upvalues: CloseMenuFunction (upval), Value (copy)
					CloseMenuFunction()
					
					if Value.onActivated then
						Value.onActivated()
					end
				end,
				ref = if i == i1 then SetFocusedItemRef else nil
			})
		end
		return List
	end, { Items, CloseMenuFunction, SetFocusedItemRef })
	local SduiContext = p2.sduiContext
	local AnalyticsContext = p2.analyticsContext
	local Enabled = #UseMemoResult > 0
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: Enabled (copy), UseStateResult2 (copy), AnalyticsContext (copy), ReportUnifiedLoggingActionFunction (upval), SduiContext (copy), Config (upval)
		if not Enabled then return end
		UseStateResult2(true)
		
		if AnalyticsContext then
			ReportUnifiedLoggingActionFunction(SduiContext, Config, AnalyticsContext)
		end
	end, { Enabled, SduiContext, AnalyticsContext })
	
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