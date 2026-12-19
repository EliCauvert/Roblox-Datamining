local Parent = script:FindFirstAncestor("Components").Parent.Parent
local FilterPillCarouselModule = require(Parent.GameFilters.Components.FilterPillCarousel)
local GetOptionContextTagModule = require(Parent.GameFilters.getOptionContextTag)
local PageScrollModule = require(Parent.PageRuntime.pageScroll)
local GetSduiRouteInfoModule = require(Parent.SduiPage.getSduiRouteInfo)
local SignalsModule = require(Parent.Signals)
local BuildCollectionAnalyticsDataModule = require(Parent.ServerConfiguredEvents.Collections.buildCollectionAnalyticsData)

local function buildSelectionsFromGroups(FilterGroups)
	local SelectedOptionIds = {}
	
	if not FilterGroups then
		return SelectedOptionIds
	end
	for _, filterGroup in FilterGroups do
		if filterGroup.filterType and filterGroup.filterType ~= "" then
			SelectedOptionIds[filterGroup.filterType] = filterGroup.selectedOptionId or filterGroup.defaultOptionId
		end
	end
	return SelectedOptionIds
end

local function convertToFilterModel(p1, SelectedOptionId)
	local DisplayName = p1.displayName
	local FilterOptions = {}
	
	for _, option in p1.options do
		table.insert(FilterOptions, {
			optionId = option.optionId,
			optionDisplayName = option.displayName,
			optionContextTag = option.optionContextTag
		})
		
		if option.optionId == SelectedOptionId then
			DisplayName = option.displayName
		end
	end
	local InactiveOptionIds = nil
	
	if p1.inactiveOptionIds and #p1.inactiveOptionIds > 0 then
		local t = {}
		
		for _, inactiveOptionId in p1.inactiveOptionIds do
			t[inactiveOptionId] = true
		end
		InactiveOptionIds = t
	end
	return {
		filterId = p1.filterId,
		filterType = p1.filterType or "",
		filterDisplayName = p1.displayName,
		filterOptions = FilterOptions,
		defaultOptionId = p1.defaultOptionId,
		selectedOptionId = SelectedOptionId,
		selectedOptionDisplayName = DisplayName,
		inactiveOptionIds = InactiveOptionIds
	}
end

return function(p2)
	-- upvalues: SignalsModule (copy), buildSelectionsFromGroups (copy), convertToFilterModel (copy), BuildCollectionAnalyticsDataModule (copy), GetOptionContextTagModule (copy), Parent (copy), PageScrollModule (copy), FilterPillCarouselModule (copy), GetSduiRouteInfoModule (copy)
	local function _(p3)
		-- upvalues: p2 (copy)
		return p2.inputs(p3).filterGroups
	end
	
	local _ = function(p3)
		-- upvalues: p2 (copy)
		return p2.inputs(p3).sduiContext
	end
	
	local _ = function(p3)
		-- upvalues: p2 (copy)
		return p2.inputs(p3).analyticsContext
	end
	
	local Signal, Signal2 = SignalsModule.createSignal({
		groups = p2.inputs(false).filterGroups,
		selections = buildSelectionsFromGroups(p2.inputs(false).filterGroups)
	})
	
	local _ = function(Groups, p3)
		-- upvalues: buildSelectionsFromGroups (upval)
		return if p3.groups == Groups then p3.selections else buildSelectionsFromGroups(Groups)
	end
	
	local Computed = SignalsModule.createComputed(function(p3)
		-- upvalues: p2 (copy), Signal (copy), buildSelectionsFromGroups (upval), convertToFilterModel (upval)
		local FilterGroups = p2.inputs(p3).filterGroups
		
		if not FilterGroups then
			return {}
		end
		local SignalResult = Signal(p3)
		local Selections = if SignalResult.groups == FilterGroups then SignalResult.selections else buildSelectionsFromGroups(FilterGroups)
		local List = {}
		
		for _, filterGroup in FilterGroups do
			local FilterType = filterGroup.filterType or ""
			table.insert(List, (convertToFilterModel(filterGroup, (if FilterType == "" then nil else Selections[FilterType]) or filterGroup.defaultOptionId)))
		end
		return List
	end)
	
	local _ = function(p4)
		-- upvalues: Computed (copy), BuildCollectionAnalyticsDataModule (upval), p2 (copy)
		local Count = #Computed(p4)
		
		return BuildCollectionAnalyticsDataModule(p2.inputs(p4).analyticsContext, "FilterPillsCarousel", Count, Count, p2.inputs(p4).sduiContext, nil)
	end
	
	local function itemAnalyticsDatas(p4)
		-- upvalues: Computed (copy), GetOptionContextTagModule (upval)
		local List = {}
		
		for ItemPosition, value in Computed(p4) do
			local OptionContextTagModule = GetOptionContextTagModule(value, value.selectedOptionId)
			
			if OptionContextTagModule == nil then
				table.insert(List, {
					itemComponentType = "FilterPill",
					id = value.filterId,
					itemPosition = ItemPosition,
					filterId = value.filterId,
					selectedOptionId = value.selectedOptionId or ""
				})
			else
				table.insert(List, {
					itemComponentType = "FilterPill",
					id = value.filterId,
					itemPosition = ItemPosition,
					filterId = value.filterId,
					selectedOptionId = value.selectedOptionId or "",
					selectedOptionContextTag = OptionContextTagModule
				})
			end
		end
		return List
	end
	
	local function onPillApplied(p5, p6)
		-- upvalues: Signal2 (copy), p2 (copy), buildSelectionsFromGroups (upval)
		Signal2(function(p7)
			-- upvalues: p2 (upval), buildSelectionsFromGroups (upval), p5 (copy), p6 (copy)
			local FilterGroups = p2.inputs(false).filterGroups
			local Copy = table.clone(if p7.groups == FilterGroups then p7.selections else buildSelectionsFromGroups(FilterGroups))
			Copy[p5] = p6
			
			if function(p8, p9, p10)
				-- upvalues: p2 (upval)
				local OnFilterAppliedFunction: (any, any, any) -> () = p2.peekInputs().onFilterApplied
				
				if OnFilterAppliedFunction then
					OnFilterAppliedFunction(p8, p9, p10)
				end
			end then
				local config = { filterSelections = Copy }
				local OnFilterAppliedFunction: (any, any, any) -> () = p2.peekInputs().onFilterApplied
				
				if OnFilterAppliedFunction then
					OnFilterAppliedFunction(nil, nil, config)
				end
			end
			return { groups = FilterGroups, selections = Copy }
		end)
	end
	
	local function onSendFilterClick(ButtonName, FilterId, SelectedOptionId, PreviousOptionId, SelectedOptionContextTag, PreviousOptionContextTag, IsActive)
		-- upvalues: p2 (copy)
		if function(p5, p6, p7)
			-- upvalues: p2 (upval)
			local OnFilterClickFunction: (any, any, any) -> () = p2.peekInputs().onFilterClick
			
			if OnFilterClickFunction then
				OnFilterClickFunction(p5, p6, p7)
			end
		end then
			local config = {
				buttonName = ButtonName,
				filterId = FilterId,
				selectedOptionId = SelectedOptionId,
				previousOptionId = PreviousOptionId,
				selectedOptionContextTag = SelectedOptionContextTag,
				previousOptionContextTag = PreviousOptionContextTag,
				isActive = IsActive
			}
			local OnFilterClickFunction: (any, any, any) -> () = p2.peekInputs().onFilterClick
			
			if OnFilterClickFunction then
				OnFilterClickFunction(nil, nil, config)
			end
		end
	end
	
	local function onSendImpressions(p5)
		-- upvalues: Parent (upval), p2 (copy), itemAnalyticsDatas (copy), Computed (copy), BuildCollectionAnalyticsDataModule (upval)
		local PeekInputsResult = p2.peekInputs()
		local ReportServerConfiguredImpressionsModule: (any, any, any, any, any, any, any) -> () = require(Parent.ServerConfiguredEvents.reportServerConfiguredImpressions)
		local SduiContext = PeekInputsResult.sduiContext
		local ItemAnalyticsDatasResult = itemAnalyticsDatas(false)
		local Count = #Computed(false)
		ReportServerConfiguredImpressionsModule(SduiContext, p5, ItemAnalyticsDatasResult, BuildCollectionAnalyticsDataModule(p2.inputs(false).analyticsContext, "FilterPillsCarousel", Count, Count, p2.inputs(false).sduiContext, nil), nil, PeekInputsResult.impressionEventName, PeekInputsResult.skipItemImpressionsLog)
	end
	
	local ChangedResult = PageScrollModule.changed(if p2.page then p2.page.scrollStore else nil)
	local ContainerRef = { current = nil }
	local Child = p2.createChild(FilterPillCarouselModule.definition, function(p5)
		-- upvalues: Computed (copy), BuildCollectionAnalyticsDataModule (upval), p2 (copy), GetSduiRouteInfoModule (upval), onPillApplied (copy), ContainerRef (copy), ChangedResult (copy), onSendImpressions (copy), onSendFilterClick (copy)
		local Count = #Computed(p5)
		local FilterPillsCarousel = BuildCollectionAnalyticsDataModule(p2.inputs(p5).analyticsContext, "FilterPillsCarousel", Count, Count, p2.inputs(p5).sduiContext, nil)
		local SduiRouteInfoModule = GetSduiRouteInfoModule(p2.inputs(p5).sduiContext)
		
		return {
			title = p2.inputs(p5).title,
			filters = Computed(p5),
			sortIndex = if FilterPillsCarousel then FilterPillsCarousel.collectionPosition else 0,
			onFilterApplied = onPillApplied,
			containerRef = ContainerRef,
			dataVersion = if SduiRouteInfoModule then SduiRouteInfoModule.pageData.dataVersion else nil,
			scrollViewPositionChangedSignal = ChangedResult,
			sendImpressions = onSendImpressions,
			sendFilterClick = onSendFilterClick
		}
	end)
	
	return {
		hasFilters = function(p5): boolean
			-- upvalues: p2 (copy)
			local FilterGroups = p2.inputs(p5).filterGroups
			
			return FilterGroups ~= nil and #FilterGroups > 0
		end,
		tag = function(p5)
			-- upvalues: p2 (copy)
			return p2.inputs(p5).tag
		end,
		title = function(p5)
			-- upvalues: p2 (copy)
			return p2.inputs(p5).title
		end,
		backgroundStyle = function(p5)
			-- upvalues: p2 (copy)
			return p2.inputs(p5).backgroundStyle
		end,
		estimatedListHeight = function(p5)
			-- upvalues: p2 (copy), Child (copy)
			local FilterGroups = p2.inputs(p5).filterGroups
			
			return if FilterGroups == nil or #FilterGroups == 0 then 0 else Child(p5).estimatedListHeight(p5)
		end,
		carousel = Child
	}
end