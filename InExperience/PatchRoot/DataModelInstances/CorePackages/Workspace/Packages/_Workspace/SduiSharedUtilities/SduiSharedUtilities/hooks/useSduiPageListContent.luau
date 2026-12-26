-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.1ms ]]

local SduiSharedUtilities = script:FindFirstAncestor("SduiSharedUtilities")
local Parent = SduiSharedUtilities.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local _ = require(Parent.AppPageShell)
local _ = require(Parent.AppCommonLib)
local SduiCoreSystemModule = require(Parent.SduiCoreSystem)
local AppNavBarModule = require(Parent.AppNavBar)
local SduiErrors = SduiCoreSystemModule.SduiErrors
local AddSduiErrorContextFieldsFunction = SduiCoreSystemModule.addSduiErrorContextFields
local SharedFlagsModule = require(Parent.SharedFlags)
local FFlagSduiIndividualFeedItemSpacing = SharedFlagsModule.FFlagSduiIndividualFeedItemSpacing
local FFlagSduiErrorPaths = SharedFlagsModule.FFlagSduiErrorPaths
local SduiFeedImpressionsDetectorModule = require(SduiSharedUtilities.SduiFeedImpressionsDetector)
local _ = require(SduiSharedUtilities.SduiIntegrationTypes)
local SduiListContentAdapterModule = require(SduiSharedUtilities.SduiListContentAdapter)
local SduiListFeedContextProviderModule = require(SduiSharedUtilities.SduiListFeedContextProvider)
local SduiListRowModule = require(SduiSharedUtilities.SduiListRow)
local SduiListVideoAutoplayModule = require(SduiSharedUtilities.SduiListVideoAutoplay)
local GetSpacingAfterFeedItemModule = require(SduiSharedUtilities.getSpacingAfterFeedItem)
local SduiPoolLayoutStoreWiringModule = require(SduiSharedUtilities.SduiPoolLayoutStoreWiring)
local SduiVerticalFeedRulesModule = require(SduiSharedUtilities.SduiVerticalFeedRules)
local T = {}

local function createRenderEntry(p1)
	-- upvalues: ReactModule (copy), SduiListRowModule (copy), SduiVerticalFeedRulesModule (copy)
	return function(Config, Index, ComponentType)
		-- upvalues: ReactModule (upval), SduiListRowModule (upval), p1 (copy), SduiVerticalFeedRulesModule (upval)
		return ReactModule.createElement(SduiListRowModule, {
			config = Config,
			index = Index,
			componentType = ComponentType,
			sduiContext = p1.sduiContext,
			debugName = SduiVerticalFeedRulesModule.getChildDebugName(SduiVerticalFeedRulesModule.getChildKey(p1.feedComponentType, Index, ComponentType), p1.impressionsTag),
			impressionsTag = p1.impressionsTag,
			selectionBehaviorLeft = p1.selectionBehaviorLeft,
			selectionBehaviorRight = p1.selectionBehaviorRight,
			refreshSignal = p1.refreshSignal,
			defaultFocusRef = p1.defaultFocusRef
		})
	end
end

local function renderBottomPadding(YOffset)
	-- upvalues: ReactModule (copy)
	return function()
		-- upvalues: ReactModule (upval), YOffset (copy)
		return ReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Size = UDim2.new(1, 0, 0, YOffset)
		})
	end
end

return function(p1)
	-- upvalues: FoundationModule (copy), AppNavBarModule (copy), ReactModule (copy), SignalsModule (copy), SduiListContentAdapterModule (copy), SignalsReactModule (copy), T (copy), FFlagSduiErrorPaths (copy), AddSduiErrorContextFieldsFunction (copy), SduiErrors (copy), SduiVerticalFeedRulesModule (copy), FFlagSduiIndividualFeedItemSpacing (copy), GetSpacingAfterFeedItemModule (copy), SduiListRowModule (copy), SduiFeedImpressionsDetectorModule (copy), SduiPoolLayoutStoreWiringModule (copy), SduiListVideoAutoplayModule (copy), SduiListFeedContextProviderModule (copy)
	local RootConfig = p1.rootConfig
	local ListContent = p1.listContent
	local SduiContext = p1.sduiContext
	local UseTokensResult = FoundationModule.Hooks.useTokens()
	local UseNavBarPlacementResult = AppNavBarModule.useNavBarPlacement()
	local UseSignalStateResult = SignalsReactModule.useSignalState((ReactModule.useMemo(function()
		-- upvalues: SignalsModule (upval), RootConfig (copy), ListContent (copy), SduiListContentAdapterModule (upval)
		return SignalsModule.createComputed(function(p2)
			-- upvalues: RootConfig (upval), ListContent (upval), SduiListContentAdapterModule (upval)
			return if RootConfig and ListContent then SduiListContentAdapterModule.readRootProps(p2, RootConfig, ListContent) else nil
		end)
	end, { RootConfig, ListContent })))
	
	if RootConfig ~= nil then
		RootConfig.analyticsContext.setLocalAnalyticsData(p1.localAnalyticsData)
	end
	local ConfigKey = p1.configKey
	local RefreshSignal = p1.refreshSignal
	local DefaultFocusRef = p1.defaultFocusRef
	local VideoPlaybackContext = SduiContext.videoPlaybackContext
	local ViewportVideoAutoplayController = if VideoPlaybackContext then VideoPlaybackContext.viewportVideoAutoplayController else nil
	local Configs = if UseSignalStateResult then UseSignalStateResult.configs else T
	local LacksItemsProp = UseSignalStateResult ~= nil and UseSignalStateResult.lacksItemsProp
	local ComponentType = if RootConfig then RootConfig.componentType else nil
	local ErrorContext = if RootConfig then RootConfig.errorContext else nil
	local ItemsProp = if ListContent then ListContent.itemsProp else nil
	ReactModule.useEffect(function()
		-- upvalues: LacksItemsProp (copy), ComponentType (copy), ItemsProp (copy), FFlagSduiErrorPaths (upval), AddSduiErrorContextFieldsFunction (upval), ErrorContext (copy), SduiContext (copy), SduiErrors (upval)
		if LacksItemsProp and ComponentType ~= nil then
			local Data = {
				componentType = ComponentType,
				name = ComponentType,
				message = `List content names {ItemsProp}, which {ComponentType} lacks`
			}
			
			if FFlagSduiErrorPaths then
				AddSduiErrorContextFieldsFunction(Data, ErrorContext)
			end
			SduiContext.dependencies.logger.reportError(SduiErrors.SduiErrorType.FailedToBuildChildren, Data, SduiContext.appPage)
		end
	end, {
		LacksItemsProp,
		ComponentType,
		ItemsProp,
		SduiContext.appPage
	})
	local ImpressionsTag = UseSignalStateResult and UseSignalStateResult.impressionsTag or (SduiContext.routeName or SduiContext.appPage)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: RootConfig (copy), SduiVerticalFeedRulesModule (upval), UseNavBarPlacementResult (copy), UseSignalStateResult (copy), ListContent (copy), UseTokensResult (copy), FFlagSduiIndividualFeedItemSpacing (upval), GetSpacingAfterFeedItemModule (upval), Configs (copy), SduiListContentAdapterModule (upval), SduiContext (copy), ImpressionsTag (copy), RefreshSignal (copy), DefaultFocusRef (copy), ReactModule (upval), SduiListRowModule (upval)
		local ComponentType = if RootConfig then RootConfig.componentType else ""
		local SelectionBehaviors, SelectionBehaviors2 = SduiVerticalFeedRulesModule.getSelectionBehaviors(UseNavBarPlacementResult, if UseSignalStateResult then UseSignalStateResult.selectionBehaviorLeft else nil, if UseSignalStateResult then UseSignalStateResult.selectionBehaviorRight else nil)
		local NoListContent: boolean = ListContent == nil or ListContent.itemGapProp == nil
		local GapBetween = if NoListContent then 0 else UseSignalStateResult and UseSignalStateResult.gapBetween or UseTokensResult.Gap.Large
		local GapAfterFirst = UseSignalStateResult and UseSignalStateResult.gapAfterFirst
		local SamePoolGap = UseSignalStateResult and UseSignalStateResult.samePoolGap or UseTokensResult.Gap.Large
		local Data = {
			sduiContext = SduiContext,
			feedComponentType = ComponentType,
			impressionsTag = ImpressionsTag,
			selectionBehaviorLeft = SelectionBehaviors,
			selectionBehaviorRight = SelectionBehaviors2,
			refreshSignal = RefreshSignal,
			defaultFocusRef = DefaultFocusRef
		}
		local PageBottomPadding = UseSignalStateResult and UseSignalStateResult.pageBottomPadding or SduiVerticalFeedRulesModule.DEFAULT_BOTTOM_PADDING
		
		return SduiListContentAdapterModule.buildListContent({
			configs = Configs,
			sduiContext = SduiContext,
			itemSpacing = if FFlagSduiIndividualFeedItemSpacing then 0 else GapBetween,
			getEntrySpacingAfter = if FFlagSduiIndividualFeedItemSpacing and not NoListContent then function(A: number)
				-- upvalues: GetSpacingAfterFeedItemModule (upval), GapBetween (copy), GapAfterFirst (copy), SamePoolGap (copy), Configs (upval)
				return GetSpacingAfterFeedItemModule(GapBetween, A, GapAfterFirst, SamePoolGap, Configs[A + 1]) or 0
			end else nil,
			onEntryWithoutComponentType = function(p2)
				-- upvalues: SduiVerticalFeedRulesModule (upval), SduiContext (upval), ComponentType (copy), Configs (upval)
				SduiVerticalFeedRulesModule.reportChildWithoutComponentType(SduiContext, ComponentType, ComponentType, p2, Configs[p2])
			end,
			renderEntry = function(Config, Index, ComponentType)
				-- upvalues: ReactModule (upval), SduiListRowModule (upval), Data (copy), SduiVerticalFeedRulesModule (upval)
				return ReactModule.createElement(SduiListRowModule, {
					config = Config,
					index = Index,
					componentType = ComponentType,
					sduiContext = Data.sduiContext,
					debugName = SduiVerticalFeedRulesModule.getChildDebugName(SduiVerticalFeedRulesModule.getChildKey(Data.feedComponentType, Index, ComponentType), Data.impressionsTag),
					impressionsTag = Data.impressionsTag,
					selectionBehaviorLeft = Data.selectionBehaviorLeft,
					selectionBehaviorRight = Data.selectionBehaviorRight,
					refreshSignal = Data.refreshSignal,
					defaultFocusRef = Data.defaultFocusRef
				})
			end,
			footer = {
				key = "bottomPadding",
				render = function()
					-- upvalues: ReactModule (upval), PageBottomPadding (copy)
					return ReactModule.createElement("Frame", {
						BackgroundTransparency = 1,
						BorderSizePixel = 0,
						Size = UDim2.new(1, 0, 0, PageBottomPadding)
					})
				end
			}
		})
	end, {
		ListContent, RootConfig, UseSignalStateResult, Configs, ImpressionsTag,
		SduiContext, RefreshSignal, DefaultFocusRef, UseTokensResult,
		UseNavBarPlacementResult
	})
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: ReactModule (upval), SduiFeedImpressionsDetectorModule (upval), SduiContext (copy), Configs (copy), ImpressionsTag (copy), SduiPoolLayoutStoreWiringModule (upval), ConfigKey (copy), ViewportVideoAutoplayController (copy), SduiListVideoAutoplayModule (upval)
		return {
			feedImpressions = ReactModule.createElement(SduiFeedImpressionsDetectorModule, {
				sduiContext = SduiContext,
				feedItems = Configs,
				impressionsTag = ImpressionsTag
			}),
			poolLayoutStore = ReactModule.createElement(SduiPoolLayoutStoreWiringModule, { configKey = ConfigKey }),
			videoAutoplay = if ViewportVideoAutoplayController then ReactModule.createElement(SduiListVideoAutoplayModule, {
				viewportVideoAutoplayController = ViewportVideoAutoplayController
			}) else nil
		}
	end, {
		Configs,
		ImpressionsTag,
		SduiContext,
		ConfigKey,
		ViewportVideoAutoplayController
	})
	local UseMemoResult2 = ReactModule.useMemo(function()
		-- upvalues: UseMemoResult (copy), UseMemoResult1 (copy), SduiListFeedContextProviderModule (upval)
		return {
			contentMode = "List",
			content = {
				items = UseMemoResult.items,
				itemSpacing = UseMemoResult.itemSpacing,
				sidecarSlot = UseMemoResult1,
				wrapper = SduiListFeedContextProviderModule
			}
		}
	end, { UseMemoResult, UseMemoResult1 })
	local HasScrollOnlyProp: boolean = UseSignalStateResult ~= nil and UseSignalStateResult.scrollOnlyProp ~= nil
	
	return if ListContent == nil or LacksItemsProp or HasScrollOnlyProp then nil else UseMemoResult2
end