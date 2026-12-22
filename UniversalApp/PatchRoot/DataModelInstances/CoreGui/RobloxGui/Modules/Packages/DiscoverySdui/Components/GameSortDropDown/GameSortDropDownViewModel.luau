local Parent = script:FindFirstAncestor("Components").Parent.Parent
local GetCompositionLayoutModule = require(Parent.AppComposition.getCompositionLayout)
local GetStoreModule = require(Parent.DesignTokens.getStore)
local GetIsCompactBreakpointModule = require(Parent.AppComposition.getIsCompactBreakpoint)
local CreateControlFocusModule = require(Parent.AppFocus.createControlFocus)
local GetFunction = require(Parent.Games.gamesListSorts).get
local SortMenuSheet = require(Parent.GameFilters.Generated.GameFiltersSheetRoutes).SortMenuSheet
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local GetSduiClientPageScopeModule = require(Parent.SduiBuilder.getSduiClientPageScope)
local SignalsModule = require(Parent.Signals)

return function(p1)
	-- upvalues: GetFunction (copy), CreateControlFocusModule (copy), GetCompositionLayoutModule (copy), GetRuntimeHostFunction (copy), SignalsModule (copy), GetIsCompactBreakpointModule (copy), GetSduiClientPageScopeModule (copy), Parent (copy), SortMenuSheet (copy), GetStoreModule (copy)
	local GetResult = GetFunction()
	local ControlFocusModule = CreateControlFocusModule()
	p1.scope.onDispose(ControlFocusModule.destroy)
	
	local function _(p2)
		-- upvalues: p1 (copy)
		return p1.inputs(p2).size
	end
	
	local _ = function(p2)
		-- upvalues: p1 (copy)
		return p1.inputs(p2).configKey
	end
	
	local CompositionLayoutModule = GetCompositionLayoutModule()
	local DisplayStore = GetRuntimeHostFunction().getDisplayStore()
	
	local function MaxHeight(p2)
		-- upvalues: DisplayStore (copy)
		return DisplayStore.getViewportSize(p2).Y * 0.5
	end
	
	local Signal, Signal2 = SignalsModule.createSignal(nil)
	
	local function isSheetOpen(p2): boolean
		-- upvalues: Signal (copy)
		return Signal(p2) == "sheet"
	end
	
	local function shouldUsePeekView(p2)
		-- upvalues: Signal (copy), GetIsCompactBreakpointModule (upval)
		local SignalResult = Signal(p2)
		
		return SignalResult ~= "dropdown" and (SignalResult == "sheet" or GetIsCompactBreakpointModule(p2))
	end
	
	local function selectedSortId(p2)
		-- upvalues: p1 (copy), GetSduiClientPageScopeModule (upval)
		local ConfigKey = p1.inputs(p2).configKey
		
		return if ConfigKey == nil then nil else GetSduiClientPageScopeModule(ConfigKey).getSignal("selectedSortId")(p2)
	end
	
	local v1 = nil
	local t = {}
	
	local function items(p2)
		-- upvalues: GetResult (copy), v1 (ref), t (ref)
		local DataResult = GetResult.data(p2)
		
		if DataResult ~= v1 then
			local List = {}
			local Sorts = (if DataResult then DataResult.sorts else nil) or {}
			for _, sort in Sorts do
				table.insert(List, { id = sort.name, text = sort.displayName })
			end
			v1 = DataResult
			t = List
		end
		return t
	end
	
	local function onItemChanged(Name)
		-- upvalues: Parent (upval), GetResult (copy), GetRuntimeHostFunction (upval), p1 (copy)
		local ReportFilterChangeWithIdFunction: (any, any, any) -> () = require(Parent.DiscoveryAnalytics.CommonGameAnalytics).reportFilterChangeWithId
		local DataResult = GetResult.data(false)
		local Sorts = (if DataResult then DataResult.sorts else nil) or {}
		for i, sort in Sorts do
			if sort.name == Name then
				ReportFilterChangeWithIdFunction(sort.gameSetTypeId, sort.gameSetTargetId, i)
				GetRuntimeHostFunction().navigation.replace("GamesList", {
					sortId = sort.name,
					pageContext = p1.peekInputs().appPage
				})
				break
			end
		end
	end
	
	local function onOpenSheetMenu()
		-- upvalues: Signal (copy), items (copy), selectedSortId (copy), onItemChanged (copy), Signal2 (copy), GetRuntimeHostFunction (upval), SortMenuSheet (upval)
		if Signal(false) ~= "sheet" then
			local ShowSheetRouteResult = nil
			local config = {
				items = items,
				selectedSortId = selectedSortId,
				onItemChanged = function(p3)
					-- upvalues: onItemChanged (upval), ShowSheetRouteResult (ref)
					onItemChanged(p3)
					local Callback: () -> () = ShowSheetRouteResult
					
					if Callback ~= nil then
						Callback()
					end
				end
			}
			Signal2("sheet")
			ShowSheetRouteResult = GetRuntimeHostFunction().showSheetRoute(SortMenuSheet, nil, {
				onDismissed = function()
					-- upvalues: Signal (upval), Signal2 (upval)
					if Signal(false) == "sheet" then
						Signal2(nil)
					end
				end
			}, config)
			
			return
		end
	end
	
	local StoreModule = GetStoreModule()
	
	return {
		estimatedListHeight = function(p3)
			-- upvalues: StoreModule (copy), GetIsCompactBreakpointModule (upval)
			local Size = StoreModule.getTokens(p3).Size
			
			return if GetIsCompactBreakpointModule(p3) then Size.Size_800 else Size.Size_1000
		end,
		items = items,
		selectedSortId = selectedSortId,
		shouldUsePeekView = shouldUsePeekView,
		selectedSortText = function(p3)
			-- upvalues: p1 (copy), GetSduiClientPageScopeModule (upval), items (copy)
			local ConfigKey = p1.inputs(p3).configKey
			local Id = if ConfigKey == nil then nil else GetSduiClientPageScopeModule(ConfigKey).getSignal("selectedSortId")(p3)
			for _, value in items(p3) do
				if value.id == Id then
					return value.text
				end
			end
			return ""
		end,
		isSheetOpen = isSheetOpen,
		maxHeight = MaxHeight,
		instanceKey = ControlFocusModule.instanceKey,
		onMenuScroller = function(p4)
			-- upvalues: ControlFocusModule (copy), Signal2 (copy), Signal (copy)
			ControlFocusModule.onMenuScroller(p4)
			
			if p4 ~= nil then
				Signal2("dropdown")
				
				return
			end
			if Signal(false) == "dropdown" then
				Signal2(nil)
			end
		end,
		onControlRef = ControlFocusModule.onControlRef,
		width = function(p4)
			-- upvalues: p1 (copy), DisplayStore (copy), CompositionLayoutModule (copy)
			local Size = p1.inputs(p4).size
			
			return if Size == nil then nil else UDim.new(Size.X.Scale, (math.min(Size.X.Offset, (math.max(0, DisplayStore.getViewportSize(p4).X - 2 * CompositionLayoutModule.getLayout(p4).margin)))))
		end,
		onItemChanged = onItemChanged,
		onOpenSheetMenu = onOpenSheetMenu
	}
end