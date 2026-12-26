-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.0ms ]]

local SduiSharedUtilities = script:FindFirstAncestor("SduiSharedUtilities")
local Parent = SduiSharedUtilities.Parent
local ReactModule = require(Parent.React)
local AppPageShellModule = require(Parent.AppPageShell)
local _ = require(Parent.AppCommonLib)
local SduiCoreSystemModule = require(Parent.SduiCoreSystem)
local Constants = require(Parent.DiscoveryTypes).Constants
local PageContext = AppPageShellModule.PageContext
local GetSduiComponentWrapperFunction = SduiCoreSystemModule.getSduiComponentWrapper
local SharedFlagsModule = require(Parent.SharedFlags)
local FFlagSduiCollectionGridRevealRows = SharedFlagsModule.FFlagSduiCollectionGridRevealRows
local FFlagAppPageShellScrollToTopFocus = SharedFlagsModule.FFlagAppPageShellScrollToTopFocus
local FFlagLuaAppSduiHomeFriendCarousel = SharedFlagsModule.FFlagLuaAppSduiHomeFriendCarousel
local SduiFeedItemModule = require(SduiSharedUtilities.SduiFeedItem)
local SduiVerticalFeedRulesModule = require(SduiSharedUtilities.SduiVerticalFeedRules)

return ReactModule.memo(function(p1)
	-- upvalues: ReactModule (copy), PageContext (copy), SduiVerticalFeedRulesModule (copy), FFlagSduiCollectionGridRevealRows (copy), FFlagAppPageShellScrollToTopFocus (copy), Constants (copy), FFlagLuaAppSduiHomeFriendCarousel (copy), SduiFeedItemModule (copy), GetSduiComponentWrapperFunction (copy)
	local UseContextResult = ReactModule.useContext(PageContext)
	local Config = p1.config
	local Index = p1.index
	local RefreshSignal = p1.refreshSignal
	local ComponentType = p1.componentType
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: SduiVerticalFeedRulesModule (upval), Index (copy), ComponentType (copy)
		return SduiVerticalFeedRulesModule.getChildLocalAnalyticsData(Index, ComponentType)
	end, { Index, ComponentType })
	local StartRowGetter = Config.startRowGetter
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: StartRowGetter (copy)
		return if StartRowGetter == nil then nil else { startRow = StartRowGetter }
	end, { StartRowGetter })
	local UseMemoResult2 = ReactModule.useMemo(function()
		-- upvalues: StartRowGetter (copy), Index (copy), FFlagSduiCollectionGridRevealRows (upval), Config (copy), FFlagAppPageShellScrollToTopFocus (upval), Constants (upval), UseContextResult (copy), FFlagLuaAppSduiHomeFriendCarousel (upval), RefreshSignal (copy)
		return {
			startRow = if StartRowGetter == nil then Index else nil,
			setDisplayedRowCount = if FFlagSduiCollectionGridRevealRows then Config.setDisplayedRowCount else nil,
			index = Index,
			selectionOrderBase = if FFlagAppPageShellScrollToTopFocus then Constants.SORT_SELECTION_ORDER_BASE + Index * Constants.SORT_INDEX_SELECTION_ORDER_MULTIPLIER else nil,
			verticalScrollingFrameRef = UseContextResult.verticalScrollingFrameRef,
			scrollViewPositionChangedSignal = UseContextResult.scrollViewPositionChangedSignal,
			refreshSignal = if FFlagLuaAppSduiHomeFriendCarousel then RefreshSignal else nil
		}
	end, {
		Config,
		Index,
		StartRowGetter,
		UseContextResult,
		RefreshSignal
	})
	
	return ReactModule.createElement(SduiFeedItemModule, {
		layoutOrder = Index,
		zIndex = SduiVerticalFeedRulesModule.getChildZIndex(Config, Index),
		index = Index,
		impressionsTag = p1.impressionsTag,
		selectionBehaviorLeft = p1.selectionBehaviorLeft,
		selectionBehaviorRight = p1.selectionBehaviorRight,
		defaultFocusRef = if FFlagAppPageShellScrollToTopFocus and Index == 1 then p1.defaultFocusRef else nil
	}, {
		Wrapper = ReactModule.createElement(GetSduiComponentWrapperFunction(Config), {
			debugName = p1.debugName,
			componentConfig = Config,
			sduiContext = p1.sduiContext,
			localAnalyticsData = UseMemoResult,
			extraLocalProps = UseMemoResult2,
			extraLocalPropSignals = UseMemoResult1
		})
	})
end)