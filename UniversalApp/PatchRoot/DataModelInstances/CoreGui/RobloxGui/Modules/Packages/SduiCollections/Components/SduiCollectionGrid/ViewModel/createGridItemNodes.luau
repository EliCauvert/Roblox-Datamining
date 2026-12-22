local Parent = script:FindFirstAncestor("Components").Parent.Parent
local SduiErrorsModule = require(Parent.SduiBuilder.SduiErrors)
local FindAnalyticsFieldModule = require(Parent.SduiBuilder.findAnalyticsField)
local DeclaresFocusModule = require(Parent.PageRuntime.declaresFocus)
local SignalsModule = require(Parent.Signals)
local CreateItemRecordsModule = require(Parent.SduiCollections.createItemRecords)
local t = {}

local function _(p1)
	-- upvalues: FindAnalyticsFieldModule (copy), t (copy)
	return FindAnalyticsFieldModule("componentType", p1.analyticsData or t) or p1.componentType
end

local function reportInvalidItem(p1, Name, p2, p3)
	-- upvalues: SduiErrorsModule (copy), FindAnalyticsFieldModule (copy), t (copy)
	if not p2 then
		p1.dependencies.logger.reportError(SduiErrorsModule.SduiErrorType.NilItem, {
			componentType = "CollectionGrid",
			name = Name,
			message = `Nil item in SduiCollectionGrid.renderItem at index {p3}`
		}, p1.appPage)
		
		return
	end
	if not p2.isBlank and (FindAnalyticsFieldModule("componentType", p2.analyticsData or t) or p2.componentType) == nil then
		p1.dependencies.logger.reportError(SduiErrorsModule.SduiErrorType.NilComponentType, {
			componentType = "CollectionGrid",
			name = Name,
			message = `Nil componentType in SduiCollectionGrid.renderItem at index {p3}`
		}, p1.appPage)
	end
end

return function(p1, p2)
	-- upvalues: Parent (copy), SignalsModule (copy), FindAnalyticsFieldModule (copy), t (copy), DeclaresFocusModule (copy), CreateItemRecordsModule (copy), reportInvalidItem (copy)
	local Computed = SignalsModule.createComputed(function(p3)
		-- upvalues: p1 (copy)
		return p1.inputs(p3).sduiContext
	end)
	
	local function _(p3)
		-- upvalues: p1 (copy)
		return p1.inputs(p3).disableSelectionOrder
	end
	
	local _ = function(p3)
		-- upvalues: p1 (copy)
		return p1.inputs(p3).selectionOrderBase
	end
	
	local ItemConfigsFunction = p2.itemConfigs
	local InheritedFunction = p2.inherited
	local VerticalGap = p2.verticalGap
	local Analytics = p2.analytics
	local ImpressionsTagFunction = Analytics.impressionsTag
	local AttachedFunction = p2.attached
	local v1 = nil
	local v2 = nil
	local v3 = nil
	local DisableSelectionOrder = nil
	local SelectionOrderBase = nil
	local v4 = nil
	local ChildNodesResult, ChildNodesResult2 = require(Parent.SduiRenderer.createSduiNode).childNodes(p1, SignalsModule.createComputed(function(p3)
		-- upvalues: ItemConfigsFunction (copy), Computed (copy), p1 (copy), InheritedFunction (copy), v1 (ref), v2 (ref), v3 (ref), DisableSelectionOrder (ref), SelectionOrderBase (ref), v4 (ref)
		local ItemConfigsResult = ItemConfigsFunction(p3)
		local ComputedResult = Computed(p3)
		local DisableSelectionOrder1 = p1.inputs(p3).disableSelectionOrder
		local SelectionOrderBase1 = p1.inputs(p3).selectionOrderBase
		local InheritedResult = InheritedFunction(p3)
		local v5 = v1
		
		if v5 == nil or v2 ~= ItemConfigsResult or v3 ~= ComputedResult or DisableSelectionOrder ~= DisableSelectionOrder1 or SelectionOrderBase ~= SelectionOrderBase1 or v4 ~= InheritedResult then
			local ItemConfigsResult1 = if v5 == nil or v2 ~= ItemConfigsResult then ItemConfigsResult else table.clone(ItemConfigsResult)
			v1 = ItemConfigsResult1
			v2 = ItemConfigsResult
			v3 = ComputedResult
			DisableSelectionOrder = DisableSelectionOrder1
			SelectionOrderBase = SelectionOrderBase1
			v4 = InheritedResult
			
			return ItemConfigsResult1
		else
			return v5
		end
	end), {
		identity = "index",
		lazy = "onRead",
		inputs = function(Config, Index)
			-- upvalues: FindAnalyticsFieldModule (upval), t (upval), Computed (copy), p1 (copy), InheritedFunction (copy), Parent (upval), Analytics (copy), VerticalGap (copy)
			if Config.isBlank then
				return nil
			end
			local ComponentType = FindAnalyticsFieldModule("componentType", Config.analyticsData or t) or Config.componentType
			
			if ComponentType == nil then
				return nil
			else
				local ComputedResult = Computed(false)
				local DisableSelectionOrder = p1.inputs(false).disableSelectionOrder
				local SelectionOrderBase = p1.inputs(false).selectionOrderBase
				local InheritedResult = InheritedFunction(false)
				local LocalAnalyticsData = {
					itemPosition = Index,
					itemComponentType = ComponentType,
					componentType = ComponentType,
					topicContentsIndex = Config.realIndex,
					topicDataPosition = Config.realIndex
				}
				Analytics.itemImpressionsDatas[Index] = require(Parent.ServerConfiguredEvents.SduiCollectionAnalyticsBuilder).buildAndValidateItemAnalyticsData(ComputedResult, Config.analyticsData, nil, LocalAnalyticsData, ComponentType, nil, Config)
				local SpanOverride = Config.spanOverride
				
				return {
					config = Config,
					sduiContext = ComputedResult,
					debugName = `{ComponentType}_{Index}`,
					extraLocalProps = {
						index = Index,
						selectionOrder = if DisableSelectionOrder or not SelectionOrderBase then nil else SelectionOrderBase + Index,
						alignmentType = if SpanOverride == nil then nil else SpanOverride.alignmentType
					},
					extraLocalPropSignals = if SpanOverride == nil then nil else { cellVerticalPadding = VerticalGap },
					localAnalyticsData = LocalAnalyticsData,
					inherited = InheritedResult
				}
			end
		end,
		attachedAt = AttachedFunction
	})
	p1.defaultFocus({ from = ChildNodesResult, eligible = DeclaresFocusModule })
	local ItemRecordsModule = CreateItemRecordsModule({
		items = ItemConfigsFunction,
		nodeByIdentity = SignalsModule.createComputed(function(p3)
			-- upvalues: ChildNodesResult (copy)
			local ViewModels = {}
			
			for _, value in ChildNodesResult(p3) do
				ViewModels[value.identity] = value.viewModel
			end
			return ViewModels
		end),
		zIndexOf = function(p4)
			-- upvalues: ItemConfigsFunction (copy)
			local ItemConfigsResultEntry = ItemConfigsFunction(false)[p4]
			
			return if ItemConfigsResultEntry and ItemConfigsResultEntry.isBlank then nil else -p4
		end
	})
	p1.whileAttached(function(p4)
		-- upvalues: Computed (copy), ImpressionsTagFunction (copy), ItemConfigsFunction (copy), AttachedFunction (copy), reportInvalidItem (upval)
		p4.effect(function(p5)
			-- upvalues: Computed (upval), ImpressionsTagFunction (upval), ItemConfigsFunction (upval), AttachedFunction (upval), reportInvalidItem (upval)
			local ComputedResult = Computed(p5)
			local ImpressionsTagResult = ImpressionsTagFunction(p5)
			
			for i, value in ItemConfigsFunction(p5) do
				if AttachedFunction(i, p5) then
					reportInvalidItem(ComputedResult, ImpressionsTagResult, value, i)
				end
			end
		end)
	end)
	
	return {
		itemRecords = ItemRecordsModule.itemRecords,
		nodeOf = function(p5, p6)
			-- upvalues: ItemRecordsModule (copy), ChildNodesResult2 (copy)
			return ItemRecordsModule.nodeOf(p5, p6) or ChildNodesResult2((tostring(p5)))
		end
	}
end