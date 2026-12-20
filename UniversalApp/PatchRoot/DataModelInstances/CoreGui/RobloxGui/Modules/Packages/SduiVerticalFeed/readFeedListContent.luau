local Parent = script:FindFirstAncestor("SduiVerticalFeed").Parent
local SduiErrorsModule = require(Parent.SduiBuilder.SduiErrors)
local ListContentTagsModule = require(script.Parent.listContentTags)
local GetSduiLoggerFunction = require(Parent.SduiBuilder.lazySduiModules).getSduiLogger

local function readConfigProp(p1, FeedItems, p2)
	local ReadResult = if p1.read == nil then nil else p1:read(FeedItems, p2)
	
	if ReadResult ~= nil then
		return ReadResult.data
	end
	local PropSignal = if p1.propSignals then p1.propSignals[FeedItems] else nil
	
	if PropSignal == nil then
		return if p1.props then p1.props[FeedItems] else nil
	else
		local PropSignalResult = PropSignal(p2)
		
		return if PropSignalResult == nil then nil else PropSignalResult.data
	end
end

local function _(p1, p2, p3)
	-- upvalues: readConfigProp (copy)
	local ConfigProp = readConfigProp(p1, p2, p3)
	
	return if type(ConfigProp) == "string" then ConfigProp else nil
end

local _ = function(p1, p2, p3)
	-- upvalues: readConfigProp (copy)
	local ConfigProp = readConfigProp(p1, p2, p3)
	
	return if type(ConfigProp) == "function" then ConfigProp else nil
end

local _ = function(p1, p2, p3)
	-- upvalues: readConfigProp (copy)
	local ConfigProp = if p2 == nil then nil else readConfigProp(p1, p2, p3)
	
	return if type(ConfigProp) == "number" then ConfigProp else nil
end

local _ = function(p1, p2, p3)
	-- upvalues: readConfigProp (copy)
	local ConfigProp = readConfigProp(p1, p2, p3)
	
	if typeof(ConfigProp) ~= "EnumItem" then
		return nil
	end
	for _, enumItem in Enum.SelectionBehavior:GetEnumItems() do
		if ConfigProp == enumItem then
			return enumItem
		end
	end
	return nil
end

return function(p4, p5, p6, Enabled)
	-- upvalues: readConfigProp (copy), GetSduiLoggerFunction (copy), SduiErrorsModule (copy), ListContentTagsModule (copy)
	local Config = p4.config
	local Surfacing = p4.surfacing
	local FullPage = if Surfacing then Surfacing.fullPage else nil
	local ListContent = if FullPage then FullPage.listContent else nil
	
	if Config == nil or ListContent == nil and not (ListContent == nil and Enabled == true) then
		return nil
	end
	local FeedItems = if ListContent == nil then "feedItems" else ListContent.itemsProp
	local ItemGapProp = if ListContent == nil then nil else ListContent.itemGapProp
	local GapAfterFirstItemProp = if ListContent == nil then nil else ListContent.gapAfterFirstItemProp
	local SamePoolItemGapProp = if ListContent == nil then nil else ListContent.samePoolItemGapProp
	local ConfigProp = if FeedItems == nil then nil else readConfigProp(Config, FeedItems, p6)
	
	if type(ConfigProp) ~= "table" then
		GetSduiLoggerFunction().reportError(SduiErrorsModule.SduiErrorType.FailedToBuildChildren, {
			name = "SduiListContent",
			componentType = Config.componentType,
			message = `list content prop {tostring(FeedItems)} is missing from the root {Config.componentType}`
		}, p5)
		
		return nil
	end
	local StickyBackgroundStyle = readConfigProp(Config, "stickyBackgroundStyle", p6)
	local StickyBackgroundStyle1 = if type(StickyBackgroundStyle) == "table" then StickyBackgroundStyle else nil
	local ItemGapProp1 = ItemGapProp or "gapBetweenFeedItems"
	local ConfigProp1 = if ItemGapProp1 == nil then nil else readConfigProp(Config, ItemGapProp1, p6)
	local GapAfterFirstItemProp1 = GapAfterFirstItemProp or "gapAfterFirstFeedItem"
	local ConfigProp2 = if GapAfterFirstItemProp1 == nil then nil else readConfigProp(Config, GapAfterFirstItemProp1, p6)
	local ConfigProp3 = if type(ConfigProp2) == "number" then ConfigProp2 else nil
	local SamePoolItemGapProp1 = SamePoolItemGapProp or "samePoolFeedItemGap"
	local ConfigProp4 = if SamePoolItemGapProp1 == nil then nil else readConfigProp(Config, SamePoolItemGapProp1, p6)
	local ConfigProp5 = if type(ConfigProp4) == "number" then ConfigProp4 else nil
	local StickyContentTagOfFunction = ListContentTagsModule.stickyContentTagOf
	local StickyContentTag = readConfigProp(Config, "stickyContentTag", p6)
	local StickyContentTag1 = if type(StickyContentTag) == "string" then StickyContentTag else nil
	local DefaultStickyContentTag = readConfigProp(Config, "defaultStickyContentTag", p6)
	local config = {
		stickyContentTag = StickyContentTag1,
		defaultStickyContentTag = if type(DefaultStickyContentTag) == "string" then DefaultStickyContentTag else nil
	}
	local ImpressionsTag = readConfigProp(Config, "impressionsTag", p6)
	local ImpressionsTag1 = if type(ImpressionsTag) == "string" then ImpressionsTag else nil
	local StickyPaddingTop = readConfigProp(Config, "stickyPaddingTop", p6)
	local StickyPaddingTop1 = if type(StickyPaddingTop) == "number" then StickyPaddingTop else nil
	local StickyPaddingBottom = readConfigProp(Config, "stickyPaddingBottom", p6)
	local StickyPaddingBottom1 = if type(StickyPaddingBottom) == "number" then StickyPaddingBottom else nil
	local GapBetweenStickyItems = readConfigProp(Config, "gapBetweenStickyItems", p6)
	local GapBetweenStickyItems1 = if type(GapBetweenStickyItems) == "number" then GapBetweenStickyItems else nil
	local GapAfterStickyItems = readConfigProp(Config, "gapAfterStickyItems", p6)
	local GapAfterStickyItems1 = if type(GapAfterStickyItems) == "number" then GapAfterStickyItems else nil
	local FeedTopMargin = readConfigProp(Config, "feedTopMargin", p6)
	local FeedTopMargin1 = if type(FeedTopMargin) == "number" then FeedTopMargin else nil
	local PageBottomPadding = readConfigProp(Config, "pageBottomPadding", p6)
	local PageBottomPadding1 = if type(PageBottomPadding) == "number" then PageBottomPadding else nil
	local IsEnableBackToTop = readConfigProp(Config, "enableBackToTop", p6) == true
	local OnRefresh = readConfigProp(Config, "onRefresh", p6)
	local OnRefresh1 = if type(OnRefresh) == "function" then OnRefresh else nil
	local OnScrollToEnd = readConfigProp(Config, "onScrollToEnd", p6)
	local OnScrollToEnd1 = if type(OnScrollToEnd) == "function" then OnScrollToEnd else nil
	local ThresholdFromEnd = readConfigProp(Config, "thresholdFromEnd", p6)
	local config1 = {
		configs = ConfigProp,
		gapBetweenItems = if type(ConfigProp1) == "number" then ConfigProp1 else nil,
		gapAfterFirstItem = ConfigProp3,
		samePoolItemGap = ConfigProp5,
		stickyItems = if type((readConfigProp(Config, "stickyItems", p6))) == "table" then readConfigProp(Config, "stickyItems", p6) else nil,
		stickyContentTag = StickyContentTagOfFunction(config),
		impressionsTag = ImpressionsTag1,
		stickyBackgroundStyle = StickyBackgroundStyle1,
		stickyPaddingTop = StickyPaddingTop1,
		stickyPaddingBottom = StickyPaddingBottom1,
		gapBetweenStickyItems = GapBetweenStickyItems1,
		gapAfterStickyItems = GapAfterStickyItems1,
		feedTopMargin = FeedTopMargin1,
		pageBottomPadding = PageBottomPadding1,
		enableBackToTop = IsEnableBackToTop,
		onRefresh = OnRefresh1,
		onScrollToEnd = OnScrollToEnd1,
		thresholdFromEnd = if type(ThresholdFromEnd) == "number" then ThresholdFromEnd else nil
	}
	local SelectionBehaviorLeft = readConfigProp(Config, "selectionBehaviorLeft", p6)
	local SelectionBehaviorLeft1 = nil
	
	if typeof(SelectionBehaviorLeft) == "EnumItem" then
		SelectionBehaviorLeft1 = nil
		
		for _, enumItem in Enum.SelectionBehavior:GetEnumItems() do
			if SelectionBehaviorLeft == enumItem then
				SelectionBehaviorLeft1 = enumItem
				break
			end
		end
	else
		SelectionBehaviorLeft1 = nil
	end
	config1.selectionBehaviorLeft = SelectionBehaviorLeft1
	local SelectionBehaviorRight = readConfigProp(Config, "selectionBehaviorRight", p6)
	local SelectionBehaviorRight1 = nil
	
	if typeof(SelectionBehaviorRight) == "EnumItem" then
		SelectionBehaviorRight1 = nil
		
		for _, enumItem1 in Enum.SelectionBehavior:GetEnumItems() do
			if SelectionBehaviorRight == enumItem1 then
				SelectionBehaviorRight1 = enumItem1
				break
			end
		end
	else
		SelectionBehaviorRight1 = nil
	end
	config1.selectionBehaviorRight = SelectionBehaviorRight1
	
	return config1
end