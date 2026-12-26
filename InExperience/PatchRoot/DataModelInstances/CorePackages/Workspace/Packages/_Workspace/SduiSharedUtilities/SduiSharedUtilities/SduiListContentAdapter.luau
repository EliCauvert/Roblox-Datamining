-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.3ms ]]

local SduiSharedUtilities = script:FindFirstAncestor("SduiSharedUtilities")
local Parent = SduiSharedUtilities.Parent
local _ = require(Parent.AppPageShell)
local _ = require(Parent.Signals)
local SduiCoreSystemModule = require(Parent.SduiCoreSystem)
local SduiVerticalFeedRulesModule = require(SduiSharedUtilities.SduiVerticalFeedRules)
local _ = require(SduiSharedUtilities.SduiIntegrationTypes)
local GetComponentConfigPropFunction = SduiCoreSystemModule.getComponentConfigProp
local T = {}

local function isSet(Enabled): boolean --[[ Line: 39 | Recovered 1 call inlined by the compiler ]]
	return Enabled ~= nil and (Enabled ~= false and (Enabled ~= 0 and Enabled ~= ""))
end

local List = {
	"enableBackToTop",
	"feedTopMargin",
	"contentTag",
	"onScrollToEnd"
}

local function readProp(p1, p2, GapAfterFirstItemProp) --[[ Line: 47 | Recovered 4 calls inlined by the compiler ]]
	-- upvalues: GetComponentConfigPropFunction (copy)
	return if GapAfterFirstItemProp == nil then nil else GetComponentConfigPropFunction(p2, GapAfterFirstItemProp, p1)
end

local function getEntryOrder(p1)
	-- upvalues: SduiVerticalFeedRulesModule (copy)
	local List = {}
	local ChildComponentTypes = {}
	
	for i, Config in p1.configs do
		local ChildComponentType = SduiVerticalFeedRulesModule.getChildComponentType(Config, p1.sduiContext)
		
		if ChildComponentType ~= nil then
			table.insert(List, i)
			ChildComponentTypes[i] = ChildComponentType
		elseif p1.onEntryWithoutComponentType then
			p1.onEntryWithoutComponentType(i)
		end
	end
	local function layoutOrderOf(p2)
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
		local Items = {}
		local GetEntrySpacingAfterFunction = p2.getEntrySpacingAfter
		local RenderEntryFunction = p2.renderEntry
		local v1 = nil
		local EntryOrder, EntryOrder2 = getEntryOrder(p2)
		
		for _, Value in EntryOrder do
			local Setting = p2.configs[Value]
			local EntryOrderEntry = EntryOrder2[Value]
			table.insert(Items, {
				key = `item{Value}_{EntryOrderEntry}`,
				spacingBefore = if GetEntrySpacingAfterFunction and v1 then GetEntrySpacingAfterFunction(v1) else nil,
				zIndex = SduiVerticalFeedRulesModule.getChildZIndex(Setting, Value),
				render = function()
					-- upvalues: RenderEntryFunction (copy), Setting (copy), Value (copy), EntryOrderEntry (copy)
					return RenderEntryFunction(Setting, Value, EntryOrderEntry)
				end
			})
			v1 = Value
		end
		local Footer = p2.footer
		
		if Footer ~= nil and v1 ~= nil then
			table.insert(Items, {
				key = Footer.key,
				spacingBefore = if GetEntrySpacingAfterFunction then GetEntrySpacingAfterFunction(v1) else nil,
				render = Footer.render
			})
		end
		return { items = Items, itemSpacing = p2.itemSpacing }
	end,
	readRootProps = function(p3, p4, p5)
		-- upvalues: GetComponentConfigPropFunction (copy), List (copy), T (copy), readProp (copy), isSet (copy)
		local IsData: boolean = p4.isComponentFilteredSignal ~= nil and p4.isComponentFilteredSignal(p3).data == true
		local ComponentConfigProp, ComponentConfigProp2 = GetComponentConfigPropFunction(p4, p5.itemsProp, p3)
		local ScrollOnlyProp = nil
		
		for _, Value in List do
			local Prop = readProp(p3, p4, Value)
			
			if isSet(Prop) then
				ScrollOnlyProp = Value
				break
			end
		end
		local ItemGapProp = p5.itemGapProp
		local GapAfterFirstItemProp = p5.gapAfterFirstItemProp
		local SamePoolItemGapProp = p5.samePoolItemGapProp
		
		return {
			configs = if IsData then T else ComponentConfigProp or T,
			lacksItemsProp = not IsData and ComponentConfigProp2 == nil,
			gapBetween = readProp(p3, p4, ItemGapProp),
			gapAfterFirst = readProp(p3, p4, GapAfterFirstItemProp),
			samePoolGap = readProp(p3, p4, SamePoolItemGapProp),
			pageBottomPadding = GetComponentConfigPropFunction(p4, "pageBottomPadding", p3),
			impressionsTag = GetComponentConfigPropFunction(p4, "impressionsTag", p3),
			selectionBehaviorLeft = GetComponentConfigPropFunction(p4, "selectionBehaviorLeft", p3),
			selectionBehaviorRight = GetComponentConfigPropFunction(p4, "selectionBehaviorRight", p3),
			scrollOnlyProp = ScrollOnlyProp
		}
	end
}