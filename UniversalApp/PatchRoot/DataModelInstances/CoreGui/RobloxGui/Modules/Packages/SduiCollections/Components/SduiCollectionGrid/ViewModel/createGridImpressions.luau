local Components = script:FindFirstAncestor("Components")
local Parent = Components.Parent.Parent
local HostFlagsModule = require(Parent.PlatformFlags.hostFlags)
local SignalsModule = require(Parent.Signals)
local CreateGameDwellObserverModule = require(Parent.DiscoveryAnalytics.Dwell.createGameDwellObserver)
local CreateGameImpressionsSenderModule = require(Components.Parent.createGameImpressionsSender)
local CreateCollectionImpressionSenderModule = require(Parent.ServerConfiguredEvents.Collections.createCollectionImpressionSender)
local SduiCollectionGridImpressionSurfaceModule = require(Components.SduiCollectionGrid.Generated.SduiCollectionGridImpressionSurface)
local AttachComponentImpressionsModule = require(Parent.PageRuntime.attachComponentImpressions)

return function(p1, p2)
	-- upvalues: CreateCollectionImpressionSenderModule (copy), CreateGameImpressionsSenderModule (copy), SignalsModule (copy), HostFlagsModule (copy), CreateGameDwellObserverModule (copy), AttachComponentImpressionsModule (copy), SduiCollectionGridImpressionSurfaceModule (copy)
	local function _(p3)
		-- upvalues: p1 (copy)
		return p1.inputs(p3).collectionItemSize
	end
	
	local ItemConfigsFunction = p2.itemConfigs
	local ContainerFrameFunction = p2.containerFrame
	local BoundAsListFunction = p2.boundAsList
	local InheritedFunction = p2.inherited
	local Analytics = p2.analytics
	local ImpressionsTag = Analytics.impressionsTag
	local CollectionAnalyticsDataRef = Analytics.collectionAnalyticsDataRef
	local GridFunction = p2.grid
	local Requests = p2.requests
	
	local function forwardSendGameImpressions(p3, p4, p5, p6, p7)
		-- upvalues: p1 (copy)
		local SendGameImpressionsFunction: (any, any, any, any, any) -> () = p1.peekInputs().sendGameImpressions
		
		if SendGameImpressionsFunction then
			SendGameImpressionsFunction(p3, p4, p5, p6, p7)
		end
	end
	
	local CollectionImpressionSenderModule = CreateCollectionImpressionSenderModule({
		componentType = "CollectionGrid",
		sduiContext = function(p3)
			-- upvalues: p1 (copy)
			return p1.inputs(p3).sduiContext
		end,
		itemConfigs = function(p3)
			-- upvalues: ItemConfigsFunction (copy)
			return (ItemConfigsFunction(p3))
		end,
		analytics = Analytics,
		startRow = function(p3)
			-- upvalues: p1 (copy)
			return p1.inputs(p3).startRow
		end,
		impressionEventName = function(p3)
			-- upvalues: p1 (copy)
			return p1.inputs(p3).impressionEventName
		end,
		skipItemImpressionsLog = function(p3)
			-- upvalues: p1 (copy)
			return p1.inputs(p3).skipItemImpressionsLog
		end,
		sendGameImpressions = CreateGameImpressionsSenderModule(function()
			-- upvalues: p1 (copy), forwardSendGameImpressions (copy)
			return if p1.peekInputs().sendGameImpressions == nil then nil else forwardSendGameImpressions
		end, function()
			-- upvalues: CollectionAnalyticsDataRef (copy)
			local Current = CollectionAnalyticsDataRef.current
			
			return if Current then Current.itemsPerRow else nil
		end),
		hasGameImpressionsOverride = function(): boolean
			-- upvalues: p1 (copy)
			return p1.peekInputs().sendGameImpressions ~= nil
		end
	})
	local CollectionImpressionSenderModuleResult = CollectionImpressionSenderModule(false)
	p1.whileAttached(function(p3)
		-- upvalues: ContainerFrameFunction (copy), BoundAsListFunction (copy), p1 (copy), CollectionImpressionSenderModuleResult (copy)
		p3.effectOnChange(function(p4)
			-- upvalues: ContainerFrameFunction (upval), BoundAsListFunction (upval), p1 (upval)
			return ContainerFrameFunction(p4) ~= nil or BoundAsListFunction(p4), p1.inputs(p4).setLogImpressions ~= nil
		end, function(p4, p5)
			-- upvalues: p1 (upval), CollectionImpressionSenderModuleResult (upval)
			if p4 and p5 then
				local SetLogImpressionsFunction: (any) -> () = p1.peekInputs().setLogImpressions
				
				if SetLogImpressionsFunction then
					SetLogImpressionsFunction(CollectionImpressionSenderModuleResult)
				end
			end
			return nil
		end)
	end)
	
	local _ = function(p3)
		-- upvalues: p1 (copy)
		return p1.inputs(p3).dwellLoggingEnabled
	end
	
	local Computed = nil
	
	local function dwellObserver(p3)
		-- upvalues: Computed (ref)
		local Callback = Computed
		
		return if Callback then Callback(p3) else nil
	end
	
	p1.whileAttached(function(p3)
		-- upvalues: Computed (ref), SignalsModule (upval), Analytics (copy), p1 (copy), HostFlagsModule (upval), CreateGameDwellObserverModule (upval), CollectionAnalyticsDataRef (copy)
		local v1 = nil
		local v2 = nil
		Computed = SignalsModule.createComputed(function(p4)
			-- upvalues: Analytics (upval), p1 (upval), HostFlagsModule (upval), v2 (ref), v1 (ref), CreateGameDwellObserverModule (upval), CollectionAnalyticsDataRef (upval)
			local CollectionAnalyticsDataResult = Analytics.collectionAnalyticsData(p4)
			local SduiContext = p1.inputs(p4).sduiContext
			local config = {
				routeName = SduiContext.routeName,
				appPage = SduiContext.appPage,
				itemSize = p1.inputs(p4).collectionItemSize,
				isEligible = if HostFlagsModule().FFlagLuaAppSduiGameDwell then p1.inputs(p4).dwellLoggingEnabled == true else false,
				collectionId = if CollectionAnalyticsDataResult then CollectionAnalyticsDataResult.collectionId else nil,
				collectionPosition = if CollectionAnalyticsDataResult then CollectionAnalyticsDataResult.collectionPosition else nil,
				collectionComponentType = if CollectionAnalyticsDataResult then CollectionAnalyticsDataResult.collectionComponentType else nil,
				itemsPerRow = if CollectionAnalyticsDataResult then CollectionAnalyticsDataResult.itemsPerRow else nil,
				startRowNumber = if CollectionAnalyticsDataResult then CollectionAnalyticsDataResult.startRowNumber else nil
			}
			local v3 = v2
			
			if v3 == nil or v3.routeName ~= config.routeName or v3.appPage ~= config.appPage or v3.itemSize ~= config.itemSize or v3.isEligible ~= config.isEligible or v3.collectionId ~= config.collectionId or v3.collectionPosition ~= config.collectionPosition or v3.collectionComponentType ~= config.collectionComponentType or v3.itemsPerRow ~= config.itemsPerRow or v3.startRowNumber ~= config.startRowNumber then
				v2 = config
				v1 = if config.isEligible then CreateGameDwellObserverModule({
					pageContext = config.routeName or config.appPage,
					getCollectionData = function()
						-- upvalues: CollectionAnalyticsDataRef (upval)
						return CollectionAnalyticsDataRef.current
					end,
					getItemData = function(p5)
						-- upvalues: Analytics (upval)
						return Analytics.itemImpressionsDatas[p5]
					end,
					collectionItemSize = config.itemSize
				}) else nil
				
				return v1
			else
				return v1
			end
		end)
		p3.onDispose(function()
			-- upvalues: v1 (ref), Computed (upval)
			local v3 = v1
			v1 = nil
			Computed = nil
			
			if v3 then
				v3.dispose("teardown")
			end
		end)
	end)
	
	local _ = function(p3)
		-- upvalues: p1 (copy)
		return p1.inputs(p3).disableImpressionsDetector
	end
	
	p1.whileAttached(function(p3)
		-- upvalues: GridFunction (copy), p1 (copy), Requests (copy)
		p3.effect(function(p4)
			-- upvalues: GridFunction (upval), p1 (upval), Requests (upval)
			local GridResult = GridFunction(p4)
			
			if GridResult == nil or GridResult.boundBandsChanges(p4)(p4) == 0 then return end
			if p1.peekInputs().onCollectionViewabilityChanged ~= nil then
				local OnCollectionViewabilityChangedFunction: () -> () = p1.peekInputs().onCollectionViewabilityChanged
				
				if OnCollectionViewabilityChangedFunction then
					OnCollectionViewabilityChangedFunction()
				end
			end
			Requests.request()
		end)
	end)
	
	local _ = function()
		-- upvalues: InheritedFunction (copy)
		local VerticalScrollingFrameRef = InheritedFunction(false).verticalScrollingFrameRef
		
		return if VerticalScrollingFrameRef then VerticalScrollingFrameRef.current else nil
	end
	
	return AttachComponentImpressionsModule(p1, SduiCollectionGridImpressionSurfaceModule, {
		impressionsTag = ImpressionsTag,
		isTracking = function(p3): boolean
			-- upvalues: p1 (copy)
			return not p1.inputs(p3).disableImpressionsDetector
		end,
		area = function(p3): string
			-- upvalues: BoundAsListFunction (copy), p1 (copy)
			return if BoundAsListFunction(p3) or p1.inputs(p3).shouldUseFrameBoundsForImpressions ~= true then "screen" else "frameClipped"
		end,
		container = ContainerFrameFunction,
		scroller = function(p3)
			-- upvalues: BoundAsListFunction (copy), InheritedFunction (copy), ContainerFrameFunction (copy)
			if BoundAsListFunction(p3) then
				local VerticalScrollingFrameRef = InheritedFunction(false).verticalScrollingFrameRef
				
				return if VerticalScrollingFrameRef then VerticalScrollingFrameRef.current else nil
			else
				return (ContainerFrameFunction(p3))
			end
		end,
		requests = Requests.pulse,
		send = CollectionImpressionSenderModule,
		visibilityObserver = dwellObserver
	})
end