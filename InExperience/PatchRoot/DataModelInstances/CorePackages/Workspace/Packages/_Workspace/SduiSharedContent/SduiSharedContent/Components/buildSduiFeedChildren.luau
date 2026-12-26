-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.2ms ]]

local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local ReactModule = require(Parent.React)
local CryoModule = require(Parent.Cryo)
local DiscoveryTypesModule = require(Parent.DiscoveryTypes)
local GetSduiComponentWrapperFunction = require(Parent.SduiCoreSystem).getSduiComponentWrapper
local SduiFeedItem = require(Parent.SduiSharedUtilities).SduiFeedItem
local GetSpacingAfterFeedItemFunction = require(Parent.SduiSharedUtilities).getSpacingAfterFeedItem
local SduiVerticalFeedRules = require(Parent.SduiSharedUtilities).SduiVerticalFeedRules
local SharedFlagsModule = require(Parent.SharedFlags)
local FFlagSduiCollectionGridRevealRows = SharedFlagsModule.FFlagSduiCollectionGridRevealRows
local FFlagAppPageShellScrollToTopFocus = SharedFlagsModule.FFlagAppPageShellScrollToTopFocus
local FFlagSduiIndividualFeedItemSpacing = SharedFlagsModule.FFlagSduiIndividualFeedItemSpacing
local FFlagSduiSamePoolFeedItemSpacing = SharedFlagsModule.FFlagSduiSamePoolFeedItemSpacing
local SortIndexSelectionOrderMultiplier = DiscoveryTypesModule.Constants.SORT_INDEX_SELECTION_ORDER_MULTIPLIER
local T = {}

return function(p1)
	-- upvalues: FFlagSduiIndividualFeedItemSpacing (copy), SduiVerticalFeedRules (copy), GetSduiComponentWrapperFunction (copy), CryoModule (copy), T (copy), FFlagSduiCollectionGridRevealRows (copy), FFlagAppPageShellScrollToTopFocus (copy), SortIndexSelectionOrderMultiplier (copy), ReactModule (copy), GetSpacingAfterFeedItemFunction (copy), FFlagSduiSamePoolFeedItemSpacing (copy), SduiFeedItem (copy)
	local Elements = {}
	local SduiContext = p1.sduiContext
	local StartRow = p1.extraLocalProps and p1.extraLocalProps.startRow
	local StartRow1 = if typeof(StartRow) == "number" then StartRow else 1
	local MaxConfigs = p1.maxConfigs
	local GapBetweenFeedItems = if FFlagSduiIndividualFeedItemSpacing then p1.gapBetweenFeedItems else nil
	local GapAfterFirstFeedItem = if FFlagSduiIndividualFeedItemSpacing then p1.gapAfterFirstFeedItem else nil
	
	for Index, Config in p1.configs do
		if MaxConfigs ~= nil and MaxConfigs < Index then break end
		local ChildComponentType = SduiVerticalFeedRules.getChildComponentType(Config, SduiContext)
		
		if not ChildComponentType then
			SduiVerticalFeedRules.reportChildWithoutComponentType(SduiContext, p1.componentType, p1.debugName, Index, Config)
			continue
		end
		local ChildKey = SduiVerticalFeedRules.getChildKey(p1.componentType, Index, ChildComponentType)
		local SduiComponentWrapper = GetSduiComponentWrapperFunction(Config)
		local ChildLocalAnalyticsData = SduiVerticalFeedRules.getChildLocalAnalyticsData(Index, ChildComponentType)
		local _ = p1.extraLocalProps
		local StartRowGetter = Config.startRowGetter
		local Data = if StartRowGetter == nil then nil else { startRow = StartRowGetter }
		local JoinResult = CryoModule.Dictionary.join(p1.extraLocalProps or T, {
			startRow = if StartRowGetter == nil then StartRow1 + Index - 1 else CryoModule.None,
			setDisplayedRowCount = if FFlagSduiCollectionGridRevealRows then Config.setDisplayedRowCount else nil
		})
		local JoinResult1 = CryoModule.Dictionary.join(JoinResult, { index = Index })
		
		if FFlagAppPageShellScrollToTopFocus and p1.selectionOrderBase ~= nil then
			JoinResult1 = CryoModule.Dictionary.join(JoinResult1, {
				selectionOrderBase = p1.selectionOrderBase + Index * SortIndexSelectionOrderMultiplier
			})
		end
		local Element = ReactModule.createElement(SduiComponentWrapper, {
			debugName = SduiVerticalFeedRules.getChildDebugName(ChildKey, p1.impressionsTag),
			componentConfig = Config,
			sduiContext = SduiContext,
			localAnalyticsData = ChildLocalAnalyticsData,
			extraLocalProps = JoinResult1,
			extraLocalPropSignals = Data
		})
		local ChildLayoutOrder: number = SduiVerticalFeedRules.getChildLayoutOrder(Config, Index)
		local ChildZIndex = SduiVerticalFeedRules.getChildZIndex(Config, Index)
		local Negated = if p1.negateImpressionIndex then -Index else Index
		local v1: number? = nil
		
		if FFlagSduiIndividualFeedItemSpacing then
			v1 = ChildLayoutOrder * 2
			local SpacingAfterFeedItem: number = GetSpacingAfterFeedItemFunction(GapBetweenFeedItems, Index, GapAfterFirstFeedItem, if FFlagSduiSamePoolFeedItemSpacing then p1.samePoolFeedItemGap else nil, if FFlagSduiSamePoolFeedItemSpacing then p1.configs[Index + 1] else nil)
			
			if SpacingAfterFeedItem ~= nil and SpacingAfterFeedItem > 0 then
				Elements[`{ChildKey}_GapAfter`] = ReactModule.createElement("Frame", {
					BackgroundTransparency = 1,
					BorderSizePixel = 0,
					Size = UDim2.new(1, 0, 0, SpacingAfterFeedItem),
					LayoutOrder = v1 + 1
				})
			end
		end
		Elements[ChildKey] = ReactModule.createElement(SduiFeedItem, {
			layoutOrder = if FFlagSduiIndividualFeedItemSpacing then v1 else ChildLayoutOrder,
			zIndex = ChildZIndex,
			index = Negated,
			impressionsTag = p1.impressionsTag,
			selectionBehaviorLeft = p1.selectionBehaviorLeft,
			selectionBehaviorRight = p1.selectionBehaviorRight,
			defaultFocusRef = if FFlagAppPageShellScrollToTopFocus and Index == 1 then p1.defaultFocusRef else nil
		}, { Item = Element })
	end
	return Elements
end