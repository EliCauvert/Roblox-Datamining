local PopForcePicker = script:FindFirstAncestor("Components").PopForcePicker
local Parent = PopForcePicker.Parent.Parent
local Parent1 = Parent.Parent
local MenuMaxHeightModule = require(Parent1.LayoutCore.menuMaxHeight)
local GetRuntimeHostFunction = require(Parent1.Host.RuntimeHost).getRuntimeHost
local GetStoreModule = require(Parent1.DesignTokens.getStore)
local SignalsModule = require(Parent1.Signals)
local PopForcePickerModelModule = require(PopForcePicker.ViewModel.PopForcePickerModel)

return function(p1)
	-- upvalues: Parent1 (copy), Parent (copy), GetRuntimeHostFunction (copy), GetStoreModule (copy), SignalsModule (copy), PopForcePickerModelModule (copy), MenuMaxHeightModule (copy)
	local TetheredPopoverModule = require(Parent1.TetheredPopover.Components.TetheredPopover)
	local GetResult = require(Parent.Generated.StateStores.PopForcePickerStateStore).get()
	local DisplayStore = GetRuntimeHostFunction().getDisplayStore()
	local StoreModule = GetStoreModule()
	p1.whileAttached(function()
		-- upvalues: GetResult (copy)
		GetResult.refresh()
	end)
	local Signal, Signal2 = SignalsModule.createSignal({})
	local Signal1, Signal2_1 = SignalsModule.createSignal(false)
	local Signal3, Signal2_2 = SignalsModule.createSignal(nil)
	local Computed = SignalsModule.createComputed(function(p2)
		-- upvalues: PopForcePickerModelModule (upval), Signal (copy), GetResult (copy)
		return PopForcePickerModelModule.buildRoster(Signal(p2), GetResult.getSelection(p2))
	end)
	
	local function onOpenChanged(p2)
		-- upvalues: GetResult (copy), Signal2 (copy), Signal2_1 (copy), Signal2_2 (copy)
		if not p2 then
			GetResult.refresh()
			Signal2(GetResult.getSnapshot() or {})
			Signal2_1(false)
			Signal2_2(nil)
			
			return
		end
	end
	
	return {
		popover = p1.createChild(TetheredPopoverModule.definition, SignalsModule.createComputed(function()
			-- upvalues: onOpenChanged (copy)
			return { onOpenChanged = onOpenChanged }
		end)),
		forcedPop = GetResult.getSelection,
		isSupported = GetResult.getSupported,
		rows = SignalsModule.createComputed(function(p2)
			-- upvalues: PopForcePickerModelModule (upval), Computed (copy), GetResult (copy), Signal1 (copy)
			return PopForcePickerModelModule.getVisibleRoster(Computed(p2), GetResult.getSelection(p2), Signal1(p2))
		end),
		hasMore = SignalsModule.createComputed(function(p2): boolean
			-- upvalues: Computed (copy), PopForcePickerModelModule (upval)
			return PopForcePickerModelModule.CLOSEST_COUNT < #Computed(p2)
		end),
		shouldShowAll = Signal1,
		errorText = Signal3,
		viewportSize = DisplayStore.getViewportSize,
		maxHeight = MenuMaxHeightModule(function(p2)
			-- upvalues: StoreModule (copy)
			return StoreModule.getTokens(p2).Margin.Medium * 2
		end, DisplayStore),
		onOpenChanged = onOpenChanged,
		onSelect = function(p2): boolean
			-- upvalues: GetResult (copy), Signal2_2 (copy)
			if GetResult.select(p2) then
				return true
			else
				Signal2_2("Could not save this location. Try again.")
				
				return false
			end
		end,
		onToggleShowAll = function()
			-- upvalues: Signal2_1 (copy), Signal1 (copy)
			Signal2_1(not Signal1(false))
		end
	}
end