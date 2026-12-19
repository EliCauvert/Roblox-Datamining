local Parent = script:FindFirstAncestor("Components").Parent.Parent
local CreateCollectionImpressionRequestsModule = require(Parent.Impressions.createCollectionImpressionRequests)
local FindAnalyticsFieldModule = require(Parent.SduiBuilder.findAnalyticsField)
local CreateCollectionAnalyticsModule = require(Parent.ServerConfiguredEvents.Collections.createCollectionAnalytics)
local CreateCollectionImpressionSenderModule = require(Parent.ServerConfiguredEvents.Collections.createCollectionImpressionSender)
local SduiCollectionAnalyticsBuilderModule = require(Parent.ServerConfiguredEvents.SduiCollectionAnalyticsBuilder)
local AttachComponentImpressionsModule = require(Parent.PageRuntime.attachComponentImpressions)
local CreateSduiNodeModule = require(Parent.SduiRenderer.createSduiNode)
local SignalsModule = require(Parent.Signals)
local SendSingleItemGameImpressionsModule = require(script.Parent.sendSingleItemGameImpressions)
local SingleItemCollectionImpressionSurfaceModule = require(script.Parent.Generated.SingleItemCollectionImpressionSurface)
local Frozen = table.freeze({})

local function _(p1)
	-- upvalues: FindAnalyticsFieldModule (copy), Frozen (copy)
	return FindAnalyticsFieldModule("componentType", p1.analyticsData or Frozen) or p1.componentType
end

return function(p1)
	-- upvalues: SignalsModule (copy), CreateCollectionAnalyticsModule (copy), CreateSduiNodeModule (copy), FindAnalyticsFieldModule (copy), Frozen (copy), SduiCollectionAnalyticsBuilderModule (copy), CreateCollectionImpressionRequestsModule (copy), AttachComponentImpressionsModule (copy), SingleItemCollectionImpressionSurfaceModule (copy), CreateCollectionImpressionSenderModule (copy), SendSingleItemGameImpressionsModule (copy)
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
	
	local function _(p2)
		-- upvalues: p1 (copy), t (copy)
		return p1.inputs(p2).inherited or t
	end
	
	local Item = nil
	local List = t1
	local Computed = SignalsModule.createComputed(function(p2)
		-- upvalues: p1 (copy), Item (ref), List (ref), t1 (copy)
		local Item1 = p1.inputs(p2).item
		
		if Item1 ~= Item then
			Item = Item1
			List = if Item1 then { Item1 } else t1
		end
		return List
	end)
	local CollectionAnalyticsModule = CreateCollectionAnalyticsModule({
		defaultComponentType = "SingleItemCollection",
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
		debugName = function(p2): string
			-- upvalues: p1 (copy)
			return `SingleItemCollection_{p1.inputs(p2).index or 0}`
		end,
		startRow = startRow,
		itemsPerRow = function(): number
			return 1
		end,
		totalNumberOfItems = function(): number
			return 1
		end,
		renders = function(p2)
			-- upvalues: p1 (copy)
			p1.inputs(p2)
		end
	})
	
	return {
		itemNode = CreateSduiNodeModule.childNode(p1, function(p2)
			-- upvalues: p1 (copy), FindAnalyticsFieldModule (upval), Frozen (upval), CollectionAnalyticsModule (copy), SduiCollectionAnalyticsBuilderModule (upval)
			local InputsResult = p1.inputs(p2)
			local Item = InputsResult.item
			
			if Item == nil then
				return nil
			end
			local ComponentType = FindAnalyticsFieldModule("componentType", Item.analyticsData or Frozen) or Item.componentType
			
			if ComponentType == nil then
				return nil
			else
				local LocalAnalyticsData = { itemPosition = 1, itemComponentType = ComponentType }
				CollectionAnalyticsModule.itemImpressionsDatas[1] = SduiCollectionAnalyticsBuilderModule.buildAndValidateItemAnalyticsData(InputsResult.sduiContext, Item.analyticsData, nil, LocalAnalyticsData, ComponentType, nil, Item.errorContext)
				
				return {
					config = Item,
					sduiContext = InputsResult.sduiContext,
					debugName = `SingleItemCollection_{ComponentType}`,
					extraLocalProps = { index = 1 },
					localAnalyticsData = LocalAnalyticsData,
					inherited = InputsResult.inherited
				}
			end
		end),
		impressionStamp = AttachComponentImpressionsModule(p1, SingleItemCollectionImpressionSurfaceModule, {
			container = nil,
			visibilityObserver = "none",
			impressionsTag = CollectionAnalyticsModule.impressionsTag,
			isTracking = function(p2): boolean
				-- upvalues: p1 (copy)
				return p1.inputs(p2).item ~= nil
			end,
			area = function(): string
				return "screen"
			end,
			scroller = function(p2)
				-- upvalues: p1 (copy), t (copy)
				local VerticalScrollingFrameRef = (p1.inputs(p2).inherited or t).verticalScrollingFrameRef
				
				return if VerticalScrollingFrameRef then VerticalScrollingFrameRef.current else nil
			end,
			requests = CreateCollectionImpressionRequestsModule(p1.whileAttached, function(p2)
				-- upvalues: p1 (copy), t (copy)
				return (p1.inputs(p2).inherited or t).impressionsRequest
			end).pulse,
			send = CreateCollectionImpressionSenderModule({
				componentType = "SingleItemCollection",
				sduiContext = sduiContext,
				itemConfigs = Computed,
				analytics = CollectionAnalyticsModule,
				startRow = startRow,
				impressionEventName = function(p2)
					-- upvalues: p1 (copy)
					return p1.inputs(p2).impressionEventName
				end,
				skipItemImpressionsLog = function(p2)
					-- upvalues: p1 (copy)
					return p1.inputs(p2).skipItemImpressionsLog
				end,
				sendGameImpressions = SendSingleItemGameImpressionsModule
			})
		}).stamp,
		inputs = p1.inputs
	}
end