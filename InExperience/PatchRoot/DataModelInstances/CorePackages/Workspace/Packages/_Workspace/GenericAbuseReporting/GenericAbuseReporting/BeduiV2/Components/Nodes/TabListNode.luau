-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.1ms ]]

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local Parent = GenericAbuseReporting.Parent
local DashModule = require(Parent.Dash)
local ReactModule = require(Parent.React)
local _ = require(GenericAbuseReporting.BeduiV2.Hooks.AbuseSheetFlow.AbuseSheetFlowTypes)
local SegmentedTabsModule = require(GenericAbuseReporting.BeduiV2.Components.SegmentedTabs)
local ListNodeV2Module = require(GenericAbuseReporting.BeduiV2.Components.Nodes.ListNodeV2)
local _ = require(GenericAbuseReporting.BeduiV2.Utils.Translate.translate)
local T = {}

local function tabHasItem(FindResult, InitialValue): boolean
	if not FindResult or not InitialValue or type(FindResult.items) ~= "table" then
		return false
	end
	for _, Item in FindResult.items do
		if type(Item) == "table" and Item.id == InitialValue then
			return true
		end
	end
	return false
end

local function getInitialTabId(Entry, InitialValue)
	-- upvalues: tabHasItem (copy)
	if InitialValue then
		for _, Value in Entry do
			if tabHasItem(Value, InitialValue) then
				return Value.id
			end
		end
	end
	return if Entry[1] then Entry[1].id else nil
end

return function(p1)
	-- upvalues: ReactModule (copy), getInitialTabId (copy), DashModule (copy), ListNodeV2Module (copy), tabHasItem (copy), T (copy), SegmentedTabsModule (copy)
	local Tabs = p1.tabs
	local UseStateResult, UseStateResult2 = ReactModule.useState(function()
		-- upvalues: getInitialTabId (upval), Tabs (copy), p1 (copy)
		return (getInitialTabId(Tabs, p1.initialValue))
	end)
	local FindResult = DashModule.find(Tabs, function(p2): boolean
		-- upvalues: UseStateResult (copy)
		return p2.id == UseStateResult
	end) or Tabs[1]
	
	return ReactModule.createElement(ListNodeV2Module, DashModule.join(p1, {
		errorText = "",
		retryButtonText = "",
		selectionResetKey = if FindResult then FindResult.id else nil,
		tabs = DashModule.None,
		initialValue = if tabHasItem(FindResult, p1.initialValue) then p1.initialValue else DashModule.None,
		items = if FindResult then FindResult.items else T,
		footerItems = if FindResult then FindResult.footerItems else nil,
		listControls = if FindResult and #Tabs >= 2 then ReactModule.createElement(SegmentedTabsModule, {
			tabs = Tabs,
			activeTabId = FindResult.id,
			onActivated = UseStateResult2
		}) else nil
	}))
end