local Parent = script:FindFirstAncestor("SduiVerticalFeed").Parent
local SduiErrorsModule = require(Parent.SduiBuilder.SduiErrors)
local AddSduiErrorContextFieldsModule = require(Parent.SduiBuilder.addSduiErrorContextFields)
local FindAnalyticsFieldModule = require(Parent.SduiBuilder.findAnalyticsField)
local GetSpacingAfterFeedItemModule = require(script.Parent.getSpacingAfterFeedItem)
local IsPlaceholderConfigFunction = require(Parent.SduiBuilder.SduiPlaceholderConfig).isPlaceholderConfig
local Frozen = table.freeze({})

return function(p1)
	-- upvalues: FindAnalyticsFieldModule (copy), Frozen (copy), AddSduiErrorContextFieldsModule (copy), SduiErrorsModule (copy), GetSpacingAfterFeedItemModule (copy), IsPlaceholderConfigFunction (copy)
	local List = {}
	local t = {}
	local SduiContext = p1.sduiContext
	local StartRow = if p1.extraLocalProps then p1.extraLocalProps.startRow else nil
	local StartRow1 = if typeof(StartRow) == "number" then StartRow else 1
	local MaxConfigs = p1.maxConfigs
	local GapBetweenFeedItems = p1.gapBetweenFeedItems
	local GapAfterFirstFeedItem = p1.gapAfterFirstFeedItem
	
	for CollectionPosition, config in p1.configs do
		if MaxConfigs ~= nil and MaxConfigs < CollectionPosition then break end
		local ComponentType = FindAnalyticsFieldModule("componentType", config.analyticsData or Frozen) or config.componentType
		
		if not ComponentType then
			local config1 = {
				componentType = p1.componentType,
				name = p1.debugName,
				message = `Nil componentType in {p1.componentType} at index {CollectionPosition}`
			}
			AddSduiErrorContextFieldsModule(config1, config.errorContext)
			SduiContext.dependencies.logger.reportError(SduiErrorsModule.SduiErrorType.NilComponentType, config1, SduiContext.appPage)
			continue
		end
		local Identifier = config.identifier
		local Text: string = if Identifier == nil then `{p1.componentType}{CollectionPosition}_{ComponentType}` else `{p1.componentType}_{Identifier}_{ComponentType}`
		local v1 = (t[Text] or 0) + 1
		t[Text] = v1
		local Text1: string = if v1 == 1 then Text else `{Text}~{v1}`
		local LocalAnalyticsData = {
			feedItemPosition = CollectionPosition,
			itemComponentType = ComponentType,
			componentType = ComponentType,
			collectionPosition = CollectionPosition
		}
		local StartRowGetter = config.startRowGetter
		local Config = if StartRowGetter == nil then nil else { startRow = StartRowGetter }
		local Copy = table.clone(p1.extraLocalProps or {})
		Copy.startRow = if StartRowGetter == nil then StartRow1 + CollectionPosition - 1 else nil
		local EntryLayout = config.entryLayout
		
		if EntryLayout ~= nil then
			Copy.entryLayout = EntryLayout
		end
		Copy.index = CollectionPosition
		
		if p1.selectionOrderBase ~= nil then
			Copy.selectionOrderBase = p1.selectionOrderBase + CollectionPosition * 100
		end
		local Props = config.props
		local LayoutOrder = if Props then Props.layoutOrder else nil
		local ZIndex = if Props then Props.zIndex else nil
		local LayoutOrder1 = if type(LayoutOrder) == "number" then LayoutOrder else CollectionPosition
		local ZIndex1 = if type(ZIndex) == "number" then ZIndex else -CollectionPosition
		local ScaledLayoutOrder = LayoutOrder1 * 2
		local SpacingAfterFeedItemModule: number = GetSpacingAfterFeedItemModule(GapBetweenFeedItems, CollectionPosition, GapAfterFirstFeedItem, p1.samePoolFeedItemGap, p1.configs[CollectionPosition + 1])
		table.insert(List, {
			key = Text1,
			config = config,
			debugName = if p1.impressionsTag == nil or p1.impressionsTag == "" then Text1 else `{Text1}_{p1.impressionsTag}`,
			localAnalyticsData = LocalAnalyticsData,
			extraLocalProps = Copy,
			extraLocalPropSignals = Config,
			layoutOrder = ScaledLayoutOrder,
			zIndex = ZIndex1,
			impressionIndex = CollectionPosition,
			selectionBehaviorLeft = p1.selectionBehaviorLeft,
			selectionBehaviorRight = p1.selectionBehaviorRight,
			defaultFocusRef = if CollectionPosition == 1 then p1.defaultFocusRef else nil,
			isPlaceholder = IsPlaceholderConfigFunction(config),
			onFrame = if p1.realItemCount == nil or CollectionPosition ~= p1.realItemCount + 1 then nil else p1.onTrailingPlaceholderFrame,
			spacingAfter = if SpacingAfterFeedItemModule == nil or SpacingAfterFeedItemModule <= 0 then nil else SpacingAfterFeedItemModule
		})
	end
	return List
end