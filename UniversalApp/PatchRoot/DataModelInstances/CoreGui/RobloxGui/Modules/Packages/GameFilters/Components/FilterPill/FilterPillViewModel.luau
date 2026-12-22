local Components = script:FindFirstAncestor("Components")
local Parent = Components.Parent.Parent
local GetIsCompactBreakpointModule = require(Parent.AppComposition.getIsCompactBreakpoint)
local CreateControlFocusModule = require(Parent.AppFocus.createControlFocus)
local MenuMaxHeightModule = require(Parent.LayoutCore.menuMaxHeight)
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local SignalsModule = require(Parent.Signals)
local FilterClickButtonNameModule = require(Components.Parent.FilterClickButtonName)
local FilterMenuSheet = require(Components.Parent.Generated.GameFiltersSheetRoutes).FilterMenuSheet
local GetOptionContextTagModule = require(Components.Parent.getOptionContextTag)

return function(p1)
	-- upvalues: GetRuntimeHostFunction (copy), SignalsModule (copy), CreateControlFocusModule (copy), GetIsCompactBreakpointModule (copy), FilterClickButtonNameModule (copy), GetOptionContextTagModule (copy), FilterMenuSheet (copy), MenuMaxHeightModule (copy)
	local function v9()
		-- upvalues: GetRuntimeHostFunction (upval)
		return GetRuntimeHostFunction().getDisplayStore()
	end
	
	local function _(p2)
		-- upvalues: p1 (copy)
		return p1.inputs(p2).filter
	end
	
	local Signal, Signal2 = SignalsModule.createSignal(false)
	local ControlFocusModule = CreateControlFocusModule()
	p1.scope.onDispose(ControlFocusModule.destroy)
	local Signal1, Signal2_1 = SignalsModule.createSignal(nil)
	
	local _ = function(p2)
		return p2.selectedOptionId or p2.defaultOptionId
	end
	
	local Computed = SignalsModule.createComputed(function(p2): boolean
		-- upvalues: p1 (copy)
		local Filter = p1.inputs(p2).filter
		
		return Filter.inactiveOptionIds ~= nil and Filter.selectedOptionId ~= nil and not Filter.inactiveOptionIds[Filter.selectedOptionId]
	end)
	local Signal3, Signal2_2 = SignalsModule.createSignal(false)
	local Computed1 = SignalsModule.createComputed(function(p2)
		-- upvalues: Signal3 (copy), Signal (copy), GetIsCompactBreakpointModule (upval)
		return not Signal3(p2) and (if Signal(p2) then true else GetIsCompactBreakpointModule(p2))
	end)
	
	local _ = function(p2, p3, p4, p5, p6, p7, p8)
		-- upvalues: p1 (copy)
		p1.peekInputs().sendFilterClick(p3, p2, p4, p5, p6, p7, p8)
	end
	
	p1.whileAttached(function(p2)
		-- upvalues: Signal1 (copy), p1 (copy)
		p2.effectOnChange(function(p3)
			-- upvalues: Signal1 (upval), p1 (upval)
			return Signal1(p3), p1.inputs(p3).index
		end, function(p3, p4)
			-- upvalues: p1 (upval)
			if p3 == nil then
				return nil
			else
				local function _(p5, p6)
					-- upvalues: p1 (upval)
					p1.peekInputs().onChipChanged(p5, p6)
				end
				
				p1.peekInputs().onChipChanged(p4, p3)
				
				return function()
					-- upvalues: p4 (copy), p1 (upval)
					p1.peekInputs().onChipChanged(p4, nil)
				end
			end
		end)
	end)
	local Flag = false
	
	return {
		text = SignalsModule.createComputed(function(p2)
			-- upvalues: p1 (copy)
			return p1.inputs(p2).filter.selectedOptionDisplayName
		end),
		isHighlighted = SignalsModule.createComputed(function(p2)
			-- upvalues: Computed (copy), Signal (copy)
			return Computed(p2) or Signal(p2)
		end),
		shouldUsePeekView = Computed1,
		dropdownItems = SignalsModule.createComputed(function(p2)
			-- upvalues: p1 (copy)
			local List = {}
			
			for _, filterOption in p1.inputs(p2).filter.filterOptions do
				table.insert(List, {
					id = filterOption.optionId,
					text = filterOption.optionDisplayName
				})
			end
			return List
		end),
		dropdownValue = SignalsModule.createComputed(function(p3)
			-- upvalues: p1 (copy)
			local Filter = p1.inputs(p3).filter
			
			return Filter.selectedOptionId or Filter.defaultOptionId
		end),
		dropdownMaxHeight = MenuMaxHeightModule(48, v9()),
		instanceKey = ControlFocusModule.instanceKey,
		onMenuScroller = function(p3)
			-- upvalues: ControlFocusModule (copy), Signal3 (copy), Signal2_2 (copy), p1 (copy), Flag (ref), FilterClickButtonNameModule (upval), GetOptionContextTagModule (upval), Computed (copy)
			ControlFocusModule.onMenuScroller(p3)
			local v1 = p3 ~= nil
			
			if v1 == Signal3(false) then return end
			Signal2_2(v1)
			local Filter = p1.inputs(false).filter
			local SelectedOptionId = Filter.selectedOptionId or Filter.defaultOptionId
			
			if v1 then
				Flag = false
				p1.peekInputs().sendFilterClick(FilterClickButtonNameModule.OpenDropdown, Filter.filterId, SelectedOptionId, nil, GetOptionContextTagModule(Filter, Filter.selectedOptionId), nil, (Computed(false)))
				
				return
			end
			if not Flag then
				p1.peekInputs().sendFilterClick(FilterClickButtonNameModule.CloseDropdown, Filter.filterId, Filter.selectedOptionId, SelectedOptionId, GetOptionContextTagModule(Filter, Filter.selectedOptionId), GetOptionContextTagModule(Filter, SelectedOptionId), true)
			end
		end,
		onDropdownRef = function(p3)
			-- upvalues: Signal2_1 (copy), ControlFocusModule (copy)
			Signal2_1(p3)
			ControlFocusModule.onControlRef(p3)
		end,
		onDropdownItemChanged = function(p3)
			-- upvalues: p1 (copy), Flag (ref), FilterClickButtonNameModule (upval), GetOptionContextTagModule (upval)
			local Filter = p1.inputs(false).filter
			local Text = tostring(p3)
			
			if Text ~= (Filter.selectedOptionId or Filter.defaultOptionId) then
				Flag = true
				p1.peekInputs().onFilterApplied(Filter.filterType, Text)
				p1.peekInputs().sendFilterClick(FilterClickButtonNameModule.Apply, Filter.filterId, Text, Filter.selectedOptionId, GetOptionContextTagModule(Filter, Text), GetOptionContextTagModule(Filter, Filter.selectedOptionId), true)
				
				return
			end
		end,
		onChipRef = function(p3)
			-- upvalues: Signal2_1 (copy)
			Signal2_1(p3)
		end,
		impressionStamp = function(p3)
			-- upvalues: p1 (copy)
			return p1.inputs(p3).impressionStamp
		end,
		impressionIndex = function(p3)
			-- upvalues: p1 (copy)
			return p1.inputs(p3).index
		end,
		onOpenSheetMenu = function()
			-- upvalues: Signal (copy), p1 (copy), Computed (copy), GetOptionContextTagModule (upval), FilterClickButtonNameModule (upval), Signal2 (copy), GetRuntimeHostFunction (upval), FilterMenuSheet (upval)
			if not Signal(false) then
				local PeekInputsResult = p1.peekInputs()
				local Filter = PeekInputsResult.filter
				local ComputedResult = Computed(false)
				local Flag = false
				local ShowSheetRouteResult = nil
				
				local function _(p3, p4, p5, p6)
					-- upvalues: PeekInputsResult (copy), Filter (copy), GetOptionContextTagModule (upval)
					PeekInputsResult.sendFilterClick(p3, Filter.filterId, p4, p5, GetOptionContextTagModule(Filter, p4), if p5 == nil then nil else GetOptionContextTagModule(Filter, p5), p6)
				end
				
				local config = {
					filter = Filter,
					apply = function(p3)
						-- upvalues: Flag (ref), PeekInputsResult (copy), Filter (copy), ShowSheetRouteResult (ref), FilterClickButtonNameModule (upval), GetOptionContextTagModule (upval)
						if Flag then return end
						Flag = true
						PeekInputsResult.onFilterApplied(Filter.filterType, p3)
						local Callback: () -> () = ShowSheetRouteResult
						
						if Callback ~= nil then
							Callback()
						end
						local SelectedOptionId = Filter.selectedOptionId
						PeekInputsResult.sendFilterClick(FilterClickButtonNameModule.Apply, Filter.filterId, p3, SelectedOptionId, GetOptionContextTagModule(Filter, p3), if SelectedOptionId == nil then nil else GetOptionContextTagModule(Filter, SelectedOptionId), true)
					end,
					close = function()
						-- upvalues: ShowSheetRouteResult (ref)
						local Callback: () -> () = ShowSheetRouteResult
						
						if Callback ~= nil then
							Callback()
						end
					end,
					onSheetGone = function(p3)
						-- upvalues: Flag (ref), FilterClickButtonNameModule (upval), Filter (copy), PeekInputsResult (copy), GetOptionContextTagModule (upval)
						if not Flag then
							local SelectedOptionId = Filter.selectedOptionId
							PeekInputsResult.sendFilterClick(FilterClickButtonNameModule.ClosePeekView, Filter.filterId, SelectedOptionId, p3, GetOptionContextTagModule(Filter, SelectedOptionId), if p3 == nil then nil else GetOptionContextTagModule(Filter, p3), true)
						end
					end
				}
				Signal2(true)
				ShowSheetRouteResult = GetRuntimeHostFunction().showSheetRoute(FilterMenuSheet, nil, {
					onDismissed = function()
						-- upvalues: Signal2 (upval)
						Signal2(false)
					end
				}, config)
				p1.peekInputs().sendFilterClick(FilterClickButtonNameModule.OpenPeekView, Filter.filterId, Filter.selectedOptionId or Filter.defaultOptionId, nil, GetOptionContextTagModule(Filter, Filter.selectedOptionId), nil, ComputedResult)
				
				return
			end
		end
	}
end