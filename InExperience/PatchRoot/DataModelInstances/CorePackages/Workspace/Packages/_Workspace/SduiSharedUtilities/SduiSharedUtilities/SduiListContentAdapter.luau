local SduiSharedUtilities = script:FindFirstAncestor("SduiSharedUtilities")
local Parent = SduiSharedUtilities.Parent
local _ = require(Parent.AppPageShell)
local _ = require(Parent.Signals)
local SduiCoreSystemModule = require(Parent.SduiCoreSystem)
local SduiVerticalFeedRulesModule = require(SduiSharedUtilities.SduiVerticalFeedRules)
local _ = require(SduiSharedUtilities.SduiIntegrationTypes)
local GetComponentConfigPropFunction = SduiCoreSystemModule.getComponentConfigProp
local t = {}

local function _(Enabled): boolean
	return Enabled ~= nil and (Enabled ~= false and (Enabled ~= 0 and Enabled ~= ""))
end

local list = {
	"enableBackToTop",
	"feedTopMargin",
	"contentTag",
	"onScrollToEnd"
}

local _ = function(p1, p2, p3)
	-- upvalues: GetComponentConfigPropFunction (copy)
	return if p3 == nil then nil else GetComponentConfigPropFunction(p2, p3, p1)
end

local function getEntryOrder(p1)
	-- upvalues: SduiVerticalFeedRulesModule (copy)
	local List = {}
	local ChildComponentTypes = {}
	
	for i, config in p1.configs do
		local ChildComponentType = SduiVerticalFeedRulesModule.getChildComponentType(config, p1.sduiContext)
		
		if ChildComponentType ~= nil then
			table.insert(List, i)
			ChildComponentTypes[i] = ChildComponentType
		elseif p1.onEntryWithoutComponentType then
			p1.onEntryWithoutComponentType(i)
		end
	end
	local function _(p2)
		-- upvalues: SduiVerticalFeedRulesModule (upval), p1 (copy)
		return SduiVerticalFeedRulesModule.getChildLayoutOrder(p1.configs[p2], p2)
	end
	
	table.sort(List, function(A, B): boolean
		-- upvalues: SduiVerticalFeedRulesModule (upval), p1 (copy)
		local ChildLayoutOrder = SduiVerticalFeedRulesModule.getChildLayoutOrder(p1.configs[A], A)
		local ChildLayoutOrder1 = SduiVerticalFeedRulesModule.getChildLayoutOrder(p1.configs[B], B)
		
		return if ChildLayoutOrder == ChildLayoutOrder1 then A < B else ChildLayoutOrder < ChildLayoutOrder1
	end)
	
	return List, ChildComponentTypes
end

return {
	buildListContent = function(p2)
		-- upvalues: getEntryOrder (copy), SduiVerticalFeedRulesModule (copy)
		local List = {}
		local GetEntrySpacingAfterFunction = p2.getEntrySpacingAfter
		local RenderEntryFunction = p2.renderEntry
		local v1 = nil
		local EntryOrder, EntryOrder2 = getEntryOrder(p2)
		
		for _, value in EntryOrder do
			local Config = p2.configs[value]
			local EntryOrderEntry = EntryOrder2[value]
			table.insert(List, {
				key = `item{value}_{EntryOrderEntry}`,
				spacingBefore = if GetEntrySpacingAfterFunction and v1 then GetEntrySpacingAfterFunction(v1) else nil,
				zIndex = SduiVerticalFeedRulesModule.getChildZIndex(Config, value),
				render = function()
					-- upvalues: RenderEntryFunction (copy), Config (copy), value (copy), EntryOrderEntry (copy)
					return RenderEntryFunction(Config, value, EntryOrderEntry)
				end
			})
			v1 = value
		end
		local Footer = p2.footer
		
		if Footer ~= nil and v1 ~= nil then
			table.insert(List, {
				key = Footer.key,
				spacingBefore = if GetEntrySpacingAfterFunction then GetEntrySpacingAfterFunction(v1) else nil,
				render = Footer.render
			})
		end
		return { items = List, itemSpacing = p2.itemSpacing }
	end,
	readRootProps = function(p3, p4, p5)
		-- upvalues: GetComponentConfigPropFunction (copy), list (copy), t (copy)
		local IsData: boolean = p4.isComponentFilteredSignal ~= nil and p4.isComponentFilteredSignal(p3).data == true
		local ComponentConfigProp, ComponentConfigProp2 = GetComponentConfigPropFunction(p4, p5.itemsProp, p3)
		local ScrollOnlyProp = nil
		
		for _, value in list do
			local ComponentConfigProp1 = if value == nil then nil else GetComponentConfigPropFunction(p4, value, p3)
			
			if ComponentConfigProp1 ~= nil and (ComponentConfigProp1 ~= false and (ComponentConfigProp1 ~= 0 and ComponentConfigProp1 ~= "")) then
				ScrollOnlyProp = value
				break
			end
		end
		local ItemGapProp = p5.itemGapProp
		local GapAfterFirstItemProp = p5.gapAfterFirstItemProp
		local SamePoolItemGapProp = p5.samePoolItemGapProp
		
		return {
			configs = if IsData then t else ComponentConfigProp or t,
			lacksItemsProp = not IsData and ComponentConfigProp2 == nil,
			gapBetween = if ItemGapProp == nil then nil else GetComponentConfigPropFunction(p4, ItemGapProp, p3),
			gapAfterFirst = if GapAfterFirstItemProp == nil then nil else GetComponentConfigPropFunction(p4, GapAfterFirstItemProp, p3),
			samePoolGap = if SamePoolItemGapProp == nil then nil else GetComponentConfigPropFunction(p4, SamePoolItemGapProp, p3),
			pageBottomPadding = GetComponentConfigPropFunction(p4, "pageBottomPadding", p3),
			impressionsTag = GetComponentConfigPropFunction(p4, "impressionsTag", p3),
			selectionBehaviorLeft = GetComponentConfigPropFunction(p4, "selectionBehaviorLeft", p3),
			selectionBehaviorRight = GetComponentConfigPropFunction(p4, "selectionBehaviorRight", p3),
			scrollOnlyProp = ScrollOnlyProp
		}
	end
}