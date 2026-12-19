local Parent = script:FindFirstAncestor("Components").Parent.Parent
local CreateCollectionImpressionRequestsModule = require(Parent.Impressions.createCollectionImpressionRequests)
local SduiErrorsModule = require(Parent.SduiBuilder.SduiErrors)
local AddSduiErrorContextFieldsModule = require(Parent.SduiBuilder.addSduiErrorContextFields)
local FindAnalyticsFieldModule = require(Parent.SduiBuilder.findAnalyticsField)
local CreateCollectionAnalyticsModule = require(Parent.ServerConfiguredEvents.Collections.createCollectionAnalytics)
local CreateCollectionImpressionSenderModule = require(Parent.ServerConfiguredEvents.Collections.createCollectionImpressionSender)
local SduiCollectionAnalyticsBuilderModule = require(Parent.ServerConfiguredEvents.SduiCollectionAnalyticsBuilder)
local AttachComponentImpressionsModule = require(Parent.PageRuntime.attachComponentImpressions)
local CreateSduiNodeModule = require(Parent.SduiRenderer.createSduiNode)
local SignalsModule = require(Parent.Signals)
local VerticalListWithImpressionsImpressionSurfaceModule = require(script.Parent.Generated.VerticalListWithImpressionsImpressionSurface)
local Frozen = table.freeze({})

local function _(p1)
	-- upvalues: FindAnalyticsFieldModule (copy), Frozen (copy)
	return FindAnalyticsFieldModule("componentType", p1.analyticsData or Frozen) or p1.componentType
end

return function(p1)
	-- upvalues: CreateCollectionAnalyticsModule (copy), SignalsModule (copy), CreateSduiNodeModule (copy), FindAnalyticsFieldModule (copy), Frozen (copy), SduiCollectionAnalyticsBuilderModule (copy), AddSduiErrorContextFieldsModule (copy), SduiErrorsModule (copy), CreateCollectionImpressionRequestsModule (copy), AttachComponentImpressionsModule (copy), VerticalListWithImpressionsImpressionSurfaceModule (copy), CreateCollectionImpressionSenderModule (copy)
	local t = {}
	local t1 = {}
	
	local function sduiContext(p2)
		-- upvalues: p1 (copy)
		return p1.inputs(p2).sduiContext
	end
	
	local function startRow(p2)
		-- upvalues: p1 (copy)
		return p1.inputs(p2).startRow
	end
	
	local function impressionEventName(p2)
		-- upvalues: p1 (copy)
		return p1.inputs(p2).impressionEventName
	end
	
	local function skipItemImpressionsLog(p2)
		-- upvalues: p1 (copy)
		return p1.inputs(p2).skipItemImpressionsLog
	end
	
	local function _(p2)
		-- upvalues: p1 (copy), t (copy)
		return p1.inputs(p2).inherited or t
	end
	
	local function itemConfigs(p2)
		-- upvalues: p1 (copy), t1 (copy)
		return p1.inputs(p2).items or t1
	end
	
	local CollectionAnalyticsModule = CreateCollectionAnalyticsModule({
		defaultComponentType = "VerticalListWithImpressions",
		whileAttached = p1.whileAttached,
		sduiContext = sduiContext,
		analyticsContext = function(p2)
			-- upvalues: p1 (copy)
			return p1.inputs(p2).analyticsContext
		end,
		componentConfig = function(p2)
			-- upvalues: p1 (copy)
			return p1.inputs(p2).componentConfig
		end,
		index = function(p2)
			-- upvalues: p1 (copy)
			return p1.inputs(p2).index or 0
		end,
		debugName = function(p2)
			-- upvalues: p1 (copy)
			return p1.inputs(p2).debugName
		end,
		startRow = startRow,
		itemsPerRow = function(): number
			return 1
		end,
		totalNumberOfItems = function(p2): number
			-- upvalues: p1 (copy), t1 (copy)
			return #(p1.inputs(p2).items or t1)
		end,
		renders = function(p2)
			-- upvalues: p1 (copy)
			p1.inputs(p2)
		end
	})
	local Signal, Signal2 = SignalsModule.createSignal(nil)
	local self = setmetatable({}, {
		__index = function(_, p2)
			-- upvalues: Signal (copy)
			return if p2 == "current" then Signal(false) else nil
		end,
		__newindex = function(_, p2, p3)
			-- upvalues: Signal2 (copy)
			if p2 == "current" then
				Signal2(p3)
			end
		end
	})
	local Computed = SignalsModule.createComputed(function(p2)
		-- upvalues: p1 (copy)
		return p1.inputs(p2).sduiContext
	end)
	local Computed1 = SignalsModule.createComputed(function(p2)
		-- upvalues: p1 (copy), t1 (copy)
		return p1.inputs(p2).items or t1
	end)
	local ChildNodesResult = CreateSduiNodeModule.childNodes(p1, function(p2)
		-- upvalues: Computed (copy), Computed1 (copy)
		Computed(p2)
		
		return Computed1(p2)
	end, {
		identity = function(_, p2): string
			return `Item_{p2}`
		end,
		inputs = function(Config, Index)
			-- upvalues: FindAnalyticsFieldModule (upval), Frozen (upval), p1 (copy), CollectionAnalyticsModule (copy), SduiCollectionAnalyticsBuilderModule (upval)
			local ComponentType = FindAnalyticsFieldModule("componentType", Config.analyticsData or Frozen) or Config.componentType
			
			if ComponentType == nil then
				return nil
			else
				local SduiContext = p1.inputs(false).sduiContext
				local DebugName = p1.peekInputs().debugName
				local LocalAnalyticsData = {
					itemPosition = Index,
					itemComponentType = ComponentType,
					componentType = ComponentType
				}
				CollectionAnalyticsModule.itemImpressionsDatas[Index] = SduiCollectionAnalyticsBuilderModule.buildAndValidateItemAnalyticsData(SduiContext, Config.analyticsData, nil, LocalAnalyticsData, ComponentType, nil, Config)
				
				return {
					config = Config,
					sduiContext = SduiContext,
					debugName = if DebugName then `{DebugName}.Item_{Index}` else `Item_{Index}`,
					extraLocalProps = { index = Index, layoutOrder = Index },
					localAnalyticsData = LocalAnalyticsData,
					inherited = p1.peekInputs().inherited
				}
			end
		end
	})
	p1.whileAttached(function(p2)
		-- upvalues: p1 (copy), CollectionAnalyticsModule (copy), t1 (copy), FindAnalyticsFieldModule (upval), Frozen (upval), AddSduiErrorContextFieldsModule (upval), SduiErrorsModule (upval)
		p2.effect(function(p3)
			-- upvalues: p1 (upval), CollectionAnalyticsModule (upval), t1 (upval), FindAnalyticsFieldModule (upval), Frozen (upval), AddSduiErrorContextFieldsModule (upval), SduiErrorsModule (upval)
			local InputsResult = p1.inputs(p3)
			local SduiContext = InputsResult.sduiContext
			local CollectionComponentTypeResult = CollectionAnalyticsModule.collectionComponentType(p3)
			local Items = InputsResult.items or t1
			for i, item in Items do
				if (FindAnalyticsFieldModule("componentType", item.analyticsData or Frozen) or item.componentType) == nil then
					local config = {
						componentType = CollectionComponentTypeResult,
						name = CollectionAnalyticsModule.impressionsTag(p3),
						message = `Nil componentType in SduiVerticalListWithImpressions at index {i}`
					}
					AddSduiErrorContextFieldsModule(config, item.errorContext)
					SduiContext.dependencies.logger.reportError(SduiErrorsModule.SduiErrorType.NilComponentType, config, SduiContext.appPage)
				end
			end
		end)
	end)
	
	return {
		rows = ChildNodesResult,
		viewNode = CreateSduiNodeModule.childNode(p1, function(p3)
			-- upvalues: p1 (copy), self (copy)
			local InputsResult = p1.inputs(p3)
			local View = InputsResult.view
			
			return if View == nil then nil else {
				config = View,
				sduiContext = InputsResult.sduiContext,
				debugName = if InputsResult.debugName then `{InputsResult.debugName}.View` else "View",
				extraLocalProps = {
					containerRef = self,
					layoutOrder = InputsResult.layoutOrder
				},
				inherited = InputsResult.inherited
			}
		end),
		impressionStamp = AttachComponentImpressionsModule(p1, VerticalListWithImpressionsImpressionSurfaceModule, {
			visibilityObserver = "none",
			impressionsTag = CollectionAnalyticsModule.impressionsTag,
			isTracking = function(p3): boolean
				-- upvalues: CollectionAnalyticsModule (copy)
				local CollectionAnalyticsDataResult = CollectionAnalyticsModule.collectionAnalyticsData(p3)
				
				return CollectionAnalyticsDataResult ~= nil and (CollectionAnalyticsDataResult.collectionId ~= nil and CollectionAnalyticsDataResult.collectionId ~= -1)
			end,
			area = function(p3): string
				-- upvalues: p1 (copy)
				return if p1.inputs(p3).respectClipAncestors then "frameClipped" else "frame"
			end,
			container = Signal,
			scroller = function(p3)
				-- upvalues: p1 (copy), t (copy), Signal (copy)
				local ImpressionsParentScrollingFrameRef = (p1.inputs(p3).inherited or t).impressionsParentScrollingFrameRef
				
				return if ImpressionsParentScrollingFrameRef and ImpressionsParentScrollingFrameRef.current then ImpressionsParentScrollingFrameRef.current else Signal(p3)
			end,
			requests = CreateCollectionImpressionRequestsModule(p1.whileAttached, function(p3)
				-- upvalues: p1 (copy), t (copy)
				return (p1.inputs(p3).inherited or t).impressionsRequest
			end).pulse,
			send = CreateCollectionImpressionSenderModule({
				componentType = "VerticalListWithImpressions",
				sendsEventTag = true,
				sduiContext = sduiContext,
				itemConfigs = itemConfigs,
				analytics = CollectionAnalyticsModule,
				startRow = startRow,
				impressionEventName = impressionEventName,
				skipItemImpressionsLog = skipItemImpressionsLog
			})
		}).stamp,
		containerRef = function()
			-- upvalues: self (copy)
			return self
		end,
		layoutOrder = function(p3)
			-- upvalues: p1 (copy)
			return p1.inputs(p3).layoutOrder
		end
	}
end