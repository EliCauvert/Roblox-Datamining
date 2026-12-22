local Parent = script:FindFirstAncestor("SduiVerticalFeed").Parent
local CreateFeedWorkModule = require(Parent.SduiVerticalFeed.createFeedWork)
local FeedLayoutModule = require(Parent.SduiVerticalFeed.feedLayout)
local GetStoreModule = require(Parent.DesignTokens.getStore)
local SignalsModule = require(Parent.Signals)
local StickyFeedItemsModule = require(Parent.SduiVerticalFeed.Components.StickyFeedItems)
local BindPoolLayoutStoreModule = require(script.Parent.bindPoolLayoutStore)

local function registerSticky(p1)
	-- upvalues: SignalsModule (copy), StickyFeedItemsModule (copy), CreateFeedWorkModule (copy)
	local Parent = p1.parent
	local InputsFunction = p1.inputs
	local Options = p1.options
	local Registrations = p1.registrations
	local InputOrDefaultFunction = p1.inputOrDefault
	
	local function _(p2)
		-- upvalues: InputsFunction (copy)
		return InputsFunction(p2).stickyItems
	end
	
	local function getHasStickyItems(p2): boolean
		-- upvalues: InputsFunction (copy)
		local StickyItems = InputsFunction(p2).stickyItems
		
		return StickyItems ~= nil and #StickyItems > 0
	end
	
	local InputOrDefaultResult = InputOrDefaultFunction(function(p2)
		return p2.stickyBackgroundStyle
	end, function(p2)
		return p2.Color.Surface.Surface_0
	end)
	local InputOrDefaultResult1 = InputOrDefaultFunction(function(p2)
		return p2.stickyPaddingTop
	end, function(p2)
		return p2.Gap.Medium
	end)
	local InputOrDefaultResult2 = InputOrDefaultFunction(function(p2)
		return p2.stickyPaddingBottom
	end, function(p2)
		return p2.Gap.Medium
	end)
	local InputOrDefaultResult3 = InputOrDefaultFunction(function(p2)
		return p2.gapBetweenStickyItems
	end, function(p2)
		return p2.Gap.Medium
	end)
	local InputOrDefaultResult4 = InputOrDefaultFunction(function(p2)
		return p2.gapAfterStickyItems
	end, function(p2)
		return p2.Gap.Medium
	end)
	
	local _ = function()
		-- upvalues: SignalsModule (upval), InputsFunction (copy), InputOrDefaultResult1 (copy), InputOrDefaultResult2 (copy), InputOrDefaultResult3 (copy), Options (copy), p1 (copy)
		return SignalsModule.createComputed(function(p2)
			-- upvalues: InputsFunction (upval), InputOrDefaultResult1 (upval), InputOrDefaultResult2 (upval), InputOrDefaultResult3 (upval), Options (upval), p1 (upval)
			local StickyItems = InputsFunction(p2).stickyItems
			
			if StickyItems ~= nil and #StickyItems > 0 then
				local v1 = InputsFunction(p2)
				
				return if v1.sduiContext == nil then nil else {
					stickyItems = InputsFunction(p2).stickyItems or {},
					sduiContext = v1.sduiContext,
					debugName = `{v1.debugName or "VerticalFeed"}.StickyHeader`,
					contentTag = v1.stickyContentTag,
					paddingTop = InputOrDefaultResult1(p2),
					paddingBottom = InputOrDefaultResult2(p2),
					gapBetweenItems = InputOrDefaultResult3(p2),
					extraLocalProps = Options.getExtraLocalProps(p2),
					impressionsTag = v1.impressionsTag,
					selectionBehaviorLeft = p1.getSelectionBehaviorLeft(p2),
					selectionBehaviorRight = p1.getSelectionBehaviorRight(p2)
				}
			else
				return nil
			end
		end)
	end
	
	local config = { inputs = nil }
	local OptionalChild = Parent.createOptionalChild(StickyFeedItemsModule.definition, function(p2)
		-- upvalues: InputsFunction (copy), config (copy), SignalsModule (upval), InputOrDefaultResult1 (copy), InputOrDefaultResult2 (copy), InputOrDefaultResult3 (copy), Options (copy), p1 (copy)
		local StickyItems = InputsFunction(p2).stickyItems
		
		if StickyItems == nil or #StickyItems <= 0 then
			return nil
		end
		local Inputs = config.inputs
		
		if Inputs == nil then
			Inputs = {
				getProps = SignalsModule.createComputed(function(p3)
					-- upvalues: InputsFunction (upval), InputOrDefaultResult1 (upval), InputOrDefaultResult2 (upval), InputOrDefaultResult3 (upval), Options (upval), p1 (upval)
					local StickyItems = InputsFunction(p3).stickyItems
					
					if StickyItems ~= nil and #StickyItems > 0 then
						local v1 = InputsFunction(p3)
						
						return if v1.sduiContext == nil then nil else {
							stickyItems = InputsFunction(p3).stickyItems or {},
							sduiContext = v1.sduiContext,
							debugName = `{v1.debugName or "VerticalFeed"}.StickyHeader`,
							contentTag = v1.stickyContentTag,
							paddingTop = InputOrDefaultResult1(p3),
							paddingBottom = InputOrDefaultResult2(p3),
							gapBetweenItems = InputOrDefaultResult3(p3),
							extraLocalProps = Options.getExtraLocalProps(p3),
							impressionsTag = v1.impressionsTag,
							selectionBehaviorLeft = p1.getSelectionBehaviorLeft(p3),
							selectionBehaviorRight = p1.getSelectionBehaviorRight(p3)
						}
					else
						return nil
					end
				end)
			}
			config.inputs = Inputs
		end
		return Inputs
	end)
	CreateFeedWorkModule(Parent, "FeedStickyRegistration", function(p2): boolean
		-- upvalues: Registrations (copy), InputsFunction (copy)
		local v1 = false
		
		if Registrations ~= nil then
			local StickyItems = InputsFunction(p2).stickyItems
			v1 = StickyItems ~= nil and #StickyItems > 0
		end
		return v1
	end, function(p2)
		-- upvalues: p1 (copy), OptionalChild (copy), InputOrDefaultResult (copy), Registrations (copy), StickyFeedItemsModule (upval)
		p2.scope.effectOnChange(function(p3)
			-- upvalues: p1 (upval), OptionalChild (upval), InputOrDefaultResult (upval)
			return p1.getIsRootFeed(p3), OptionalChild(p3), InputOrDefaultResult(p3)
		end, function(p3, ViewModel, BackgroundStyle)
			-- upvalues: Registrations (upval), StickyFeedItemsModule (upval)
			return if Registrations == nil or not p3 or ViewModel == nil then nil else Registrations.registerSticky({
				component = StickyFeedItemsModule,
				viewModel = ViewModel,
				backgroundStyle = BackgroundStyle
			})
		end)
		
		return {}
	end)
	
	return {
		getHasStickyItems = getHasStickyItems,
		getGapAfterStickyItems = InputOrDefaultResult4
	}
end

local function registerTopInset(p1, p2)
	-- upvalues: FeedLayoutModule (copy), CreateFeedWorkModule (copy)
	local InputsFunction = p1.inputs
	local Registrations = p1.registrations
	local GetHasStickyItemsFunction = p2.getHasStickyItems
	local GetGapAfterStickyItemsFunction = p2.getGapAfterStickyItems
	local GetGapBetweenFeedItemsFunction = p1.getGapBetweenFeedItems
	
	local function _(p3)
		-- upvalues: InputsFunction (copy)
		return InputsFunction(p3).feedTopMargin
	end
	
	local function getStickyGap(p3)
		-- upvalues: FeedLayoutModule (upval), GetHasStickyItemsFunction (copy), GetGapAfterStickyItemsFunction (copy), GetGapBetweenFeedItemsFunction (copy)
		return FeedLayoutModule.stickyGapOf(GetHasStickyItemsFunction(p3), GetGapAfterStickyItemsFunction(p3), GetGapBetweenFeedItemsFunction(p3))
	end
	
	local function getTopMargin(p3)
		-- upvalues: FeedLayoutModule (upval), GetHasStickyItemsFunction (copy), InputsFunction (copy), GetGapBetweenFeedItemsFunction (copy)
		return FeedLayoutModule.topMarginOf(GetHasStickyItemsFunction(p3), InputsFunction(p3).feedTopMargin, GetGapBetweenFeedItemsFunction(p3))
	end
	
	local function getRegistersTopInset(p3)
		-- upvalues: Registrations (copy), p1 (copy)
		return Registrations ~= nil and p1.getIsRootFeed(p3)
	end
	
	local GetItemsBuiltFunction = p1.options.getItemsBuilt
	CreateFeedWorkModule(p1.parent, "FeedTopInsetRegistration", function(p3): boolean
		-- upvalues: Registrations (copy), p1 (copy), FeedLayoutModule (upval), GetHasStickyItemsFunction (copy), GetGapAfterStickyItemsFunction (copy), InputsFunction (copy), GetGapBetweenFeedItemsFunction (copy)
		if Registrations ~= nil and p1.getIsRootFeed(p3) then
			local PInsetOf: number = FeedLayoutModule.topInsetOf(GetHasStickyItemsFunction(p3), GetGapAfterStickyItemsFunction(p3), InputsFunction(p3).feedTopMargin, GetGapBetweenFeedItemsFunction(p3))
			
			return PInsetOf ~= nil and PInsetOf > 0
		else
			return false
		end
	end, function(p3)
		-- upvalues: GetItemsBuiltFunction (copy), GetHasStickyItemsFunction (copy), GetGapAfterStickyItemsFunction (copy), InputsFunction (copy), GetGapBetweenFeedItemsFunction (copy), Registrations (copy), FeedLayoutModule (upval)
		p3.scope.effectOnChange(function(p4)
			-- upvalues: GetItemsBuiltFunction (upval), GetHasStickyItemsFunction (upval), GetGapAfterStickyItemsFunction (upval), InputsFunction (upval), GetGapBetweenFeedItemsFunction (upval)
			return GetItemsBuiltFunction == nil or GetItemsBuiltFunction(p4), GetHasStickyItemsFunction(p4), GetGapAfterStickyItemsFunction(p4), InputsFunction(p4).feedTopMargin, GetGapBetweenFeedItemsFunction(p4)
		end, function(p4, p5, p6, p7, p8)
			-- upvalues: Registrations (upval), FeedLayoutModule (upval)
			if Registrations == nil or not p4 then
				return nil
			else
				local PInsetOf: number = FeedLayoutModule.topInsetOf(p5, p6, p7, p8)
				
				return if PInsetOf == nil or PInsetOf <= 0 then nil else Registrations.registerTopInset(PInsetOf)
			end
		end)
		
		return {}
	end)
	
	return {
		getStickyGap = getStickyGap,
		getTopMargin = getTopMargin,
		getRegistersTopInset = getRegistersTopInset
	}
end

local function registerPullToRefresh(p1)
	-- upvalues: CreateFeedWorkModule (copy)
	local InputsFunction = p1.inputs
	local Registrations = p1.registrations
	local Options = p1.options
	
	local function _(p2)
		-- upvalues: InputsFunction (copy)
		return InputsFunction(p2).onRefresh
	end
	
	CreateFeedWorkModule(p1.parent, "FeedRefreshRegistration", function(p2): boolean
		-- upvalues: Registrations (copy), InputsFunction (copy)
		return Registrations ~= nil and InputsFunction(p2).onRefresh ~= nil
	end, function(p2)
		-- upvalues: p1 (copy), Registrations (copy), Options (copy), InputsFunction (copy)
		p2.scope.effectOnChange(function(p3)
			-- upvalues: p1 (upval)
			return p1.whenMounted(p3), p1.getIsRootFeed(p3)
		end, function(p3, p4)
			-- upvalues: Registrations (upval), Options (upval), InputsFunction (upval)
			return if Registrations == nil or not p3 or not p4 then nil else Registrations.registerRefresh(function(_)
				-- upvalues: Options (upval), InputsFunction (upval)
				if Options.beforeRefresh then
					Options.beforeRefresh()
				end
				local OnRefreshFunction = InputsFunction(false).onRefresh
				
				return if OnRefreshFunction then OnRefreshFunction() else nil
			end)
		end)
		
		return {}
	end)
end

local function registerPagination(p1)
	-- upvalues: SignalsModule (copy), CreateFeedWorkModule (copy)
	local InputsFunction = p1.inputs
	local Options = p1.options
	local ScrollStore = if p1.page then p1.page.scrollStore else nil
	
	local function getRegistersEndReached(p2)
		-- upvalues: ScrollStore (copy), p1 (copy)
		return ScrollStore ~= nil and p1.getIsRootFeed(p2)
	end
	
	local function _(p2)
		-- upvalues: InputsFunction (copy)
		return InputsFunction(p2).onScrollToEnd
	end
	
	local function getThresholdFromEnd(p2)
		-- upvalues: InputsFunction (copy)
		return InputsFunction(p2).thresholdFromEnd or 600
	end
	
	local GetEndReachedEnabled = Options.getEndReachedEnabled or SignalsModule.createComputed(function(): boolean
		return true
	end)
	local GetRealContentEnd = Options.getRealContentEnd or SignalsModule.createComputed(function()
		return nil
	end)
	CreateFeedWorkModule(p1.parent, "FeedEndReachedRegistration", function(p2): boolean
		-- upvalues: ScrollStore (copy), p1 (copy), InputsFunction (copy)
		return ScrollStore ~= nil and (ScrollStore ~= nil and (p1.getIsRootFeed(p2) and InputsFunction(p2).onScrollToEnd ~= nil))
	end, function(p2)
		-- upvalues: p1 (copy), InputsFunction (copy), ScrollStore (copy), GetEndReachedEnabled (copy), GetRealContentEnd (copy)
		p2.scope.effectOnChange(function(p3)
			-- upvalues: p2 (copy), p1 (upval), InputsFunction (upval)
			return p2.attached(p3), p1.whenMounted(p3), InputsFunction(p3).thresholdFromEnd or 600
		end, function(p3, p4, Threshold)
			-- upvalues: ScrollStore (upval), InputsFunction (upval), GetEndReachedEnabled (upval), GetRealContentEnd (upval)
			return if ScrollStore == nil or not p3 or not p4 then nil else ScrollStore.registerEndReached({
				threshold = Threshold,
				onEndReached = function()
					-- upvalues: InputsFunction (upval)
					local OnScrollToEndFunction: () -> () = InputsFunction(false).onScrollToEnd
					
					if OnScrollToEndFunction then
						OnScrollToEndFunction()
					end
				end,
				enabled = GetEndReachedEnabled,
				realContentEnd = GetRealContentEnd
			})
		end)
		
		return {}
	end)
	
	return {
		getRegistersEndReached = getRegistersEndReached,
		getThresholdFromEnd = getThresholdFromEnd
	}
end

local function _(p1)
	-- upvalues: CreateFeedWorkModule (copy), Parent (copy)
	local Inputs = p1.inputs
	local Registrations = p1.registrations
	CreateFeedWorkModule(p1.parent, "FeedScrollTrackerRegistration", function(p2): boolean
		-- upvalues: Registrations (copy), Inputs (copy)
		return Registrations ~= nil and Inputs(p2).scrollPerformanceIntervalName ~= nil
	end, function(p2)
		-- upvalues: p1 (copy), Inputs (copy), Registrations (copy), Parent (upval)
		p2.scope.effectOnChange(function(p3)
			-- upvalues: p2 (copy), p1 (upval), Inputs (upval)
			return p2.attached(p3), p1.whenMounted(p3), Inputs(p3).scrollPerformanceIntervalName, p1.getIsRootFeed(p3)
		end, function(p3, p4, p5, p6)
			-- upvalues: Registrations (upval), Parent (upval)
			return if Registrations == nil or not p3 or not p4 or p5 == nil or not p6 then nil else Registrations.registerScrollTracker(function(p7)
				-- upvalues: Parent (upval), p5 (copy)
				return require(Parent.IntervalPerformanceTracker.createScrollIntervalPerformanceTracker)(p5, p7)
			end)
		end)
		
		return {}
	end)
end

local function bindPool(p1)
	-- upvalues: CreateFeedWorkModule (copy), BindPoolLayoutStoreModule (copy)
	local InputsFunction = p1.inputs
	local Page = p1.page
	
	local function _(p2)
		-- upvalues: InputsFunction (copy)
		local SduiContext = InputsFunction(p2).sduiContext
		
		return if SduiContext then SduiContext.configKey else nil
	end
	
	CreateFeedWorkModule(p1.parent, "FeedPoolBinding", function(p2): boolean
		-- upvalues: Page (copy), InputsFunction (copy)
		local Flag = false
		
		if Page ~= nil then
			Flag = false
			
			if Page.layoutStore ~= nil then
				local SduiContext = InputsFunction(p2).sduiContext
				Flag = (if SduiContext then SduiContext.configKey else nil) ~= nil
			end
		end
		return Flag
	end, function(p2)
		-- upvalues: p1 (copy), InputsFunction (copy), Page (copy), BindPoolLayoutStoreModule (upval)
		p2.scope.effectOnChange(function(p3)
			-- upvalues: p1 (upval), InputsFunction (upval)
			local WhenMountedResult = p1.whenMounted(p3)
			local SduiContext = InputsFunction(p3).sduiContext
			
			if SduiContext then
				return WhenMountedResult, SduiContext.configKey
			else
				return WhenMountedResult, nil
			end
		end, function(p3, p4)
			-- upvalues: Page (upval), BindPoolLayoutStoreModule (upval)
			local LayoutStore = if Page then Page.layoutStore else nil
			
			return if p3 and LayoutStore ~= nil and p4 ~= nil then BindPoolLayoutStoreModule(p4, LayoutStore) else nil
		end)
		
		return {}
	end)
end

return function(Parent1, Page, Callback, Options)
	-- upvalues: GetStoreModule (copy), SignalsModule (copy), FeedLayoutModule (copy), registerSticky (copy), registerTopInset (copy), registerPullToRefresh (copy), registerPagination (copy), CreateFeedWorkModule (copy), Parent (copy), bindPool (copy)
	local GetMountedFunction = Options.getMounted
	local StoreModule = GetStoreModule()
	
	local function inputOrDefault(Callback1, Callback2)
		-- upvalues: Callback (copy), StoreModule (copy)
		return function(p1)
			-- upvalues: Callback1 (copy), Callback (upval), Callback2 (copy), StoreModule (upval)
			local CallbackResult = Callback1(Callback(p1))
			
			return if CallbackResult == nil then Callback2(StoreModule.getTokens(p1)) else CallbackResult
		end
	end
	
	local Computed = SignalsModule.createComputed(function(p1)
		-- upvalues: FeedLayoutModule (upval), Callback (copy), Parent1 (copy)
		return (FeedLayoutModule.selectionBehaviors(Callback(p1), Parent1.navPlacement(p1)))
	end)
	
	local function getSelectionBehaviorRight(p1)
		-- upvalues: FeedLayoutModule (upval), Callback (copy)
		local _, SelectionBehaviorsResult2 = FeedLayoutModule.selectionBehaviors(Callback(p1), nil)
		
		return SelectionBehaviorsResult2
	end
	
	local function getSpacing(p1)
		-- upvalues: FeedLayoutModule (upval), Callback (copy), StoreModule (copy)
		return FeedLayoutModule.feedSpacing(Callback(p1), StoreModule.getTokens(p1))
	end
	
	local config = {
		parent = Parent1,
		page = Page,
		registrations = if Page then Page.registrations else nil,
		inputs = Callback,
		options = Options,
		whenMounted = function(p1)
			-- upvalues: GetMountedFunction (copy)
			return GetMountedFunction == nil or GetMountedFunction(p1)
		end,
		getIsRootFeed = function(p1)
			-- upvalues: Callback (copy)
			return Callback(p1).isRootFeed
		end,
		inputOrDefault = inputOrDefault,
		getGapBetweenFeedItems = function(p1)
			-- upvalues: FeedLayoutModule (upval), Callback (copy), StoreModule (copy)
			return FeedLayoutModule.feedSpacing(Callback(p1), StoreModule.getTokens(p1)).gapBetweenFeedItems
		end,
		getSelectionBehaviorLeft = Computed,
		getSelectionBehaviorRight = getSelectionBehaviorRight
	}
	local RegisterStickyResult = registerSticky(config)
	local RegisterTopInsetResult = registerTopInset(config, RegisterStickyResult)
	registerPullToRefresh(config)
	local RegisterPaginationResult = registerPagination(config)
	local InputsFunction = config.inputs
	local Registrations = config.registrations
	CreateFeedWorkModule(config.parent, "FeedScrollTrackerRegistration", function(p1): boolean
		-- upvalues: Registrations (copy), InputsFunction (copy)
		return Registrations ~= nil and InputsFunction(p1).scrollPerformanceIntervalName ~= nil
	end, function(p1)
		-- upvalues: config (copy), InputsFunction (copy), Registrations (copy), Parent (upval)
		p1.scope.effectOnChange(function(p2)
			-- upvalues: p1 (copy), config (upval), InputsFunction (upval)
			return p1.attached(p2), config.whenMounted(p2), InputsFunction(p2).scrollPerformanceIntervalName, config.getIsRootFeed(p2)
		end, function(p2, p3, p4, p5)
			-- upvalues: Registrations (upval), Parent (upval)
			return if Registrations == nil or not p2 or not p3 or p4 == nil or not p5 then nil else Registrations.registerScrollTracker(function(p6)
				-- upvalues: Parent (upval), p4 (copy)
				return require(Parent.IntervalPerformanceTracker.createScrollIntervalPerformanceTracker)(p4, p6)
			end)
		end)
		
		return {}
	end)
	bindPool(config)
	
	return {
		inputOrDefault = inputOrDefault,
		getHasStickyItems = RegisterStickyResult.getHasStickyItems,
		getGapAfterStickyItems = RegisterStickyResult.getGapAfterStickyItems,
		getSelectionBehaviorLeft = Computed,
		getSelectionBehaviorRight = getSelectionBehaviorRight,
		getSpacing = getSpacing,
		getStickyGap = RegisterTopInsetResult.getStickyGap,
		getTopMargin = RegisterTopInsetResult.getTopMargin,
		getRegistersTopInset = RegisterTopInsetResult.getRegistersTopInset,
		getRegistersEndReached = RegisterPaginationResult.getRegistersEndReached,
		getThresholdFromEnd = RegisterPaginationResult.getThresholdFromEnd
	}
end