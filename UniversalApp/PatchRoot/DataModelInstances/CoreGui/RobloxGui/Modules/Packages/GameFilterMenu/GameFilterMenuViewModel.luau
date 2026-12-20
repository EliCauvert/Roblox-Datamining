local Parent = script:FindFirstAncestor("GameFilterMenu").Parent
local FilterMenuContentModule = require(Parent.GameFilters.Components.FilterMenuContent)
local FilterMenuSheet = require(Parent.GameFilters.Generated.GameFiltersSheetRoutes).FilterMenuSheet
local SignalsModule = require(Parent.Signals)
local t = {}

return function(p1)
	-- upvalues: FilterMenuSheet (copy), SignalsModule (copy), FilterMenuContentModule (copy), t (copy)
	local EntryKey = p1.entryKey
	local PayloadOfResult = if EntryKey == nil then nil else FilterMenuSheet.payloadOf(EntryKey)
	local Filter = if PayloadOfResult == nil then nil else PayloadOfResult.filter
	local SelectedOptionId = if Filter == nil then "" else Filter.selectedOptionId or Filter.defaultOptionId
	local Signal, Signal2 = SignalsModule.createSignal(SelectedOptionId)
	
	if PayloadOfResult ~= nil then
		p1.scope.onDispose(function()
			-- upvalues: PayloadOfResult (copy), Signal (copy)
			PayloadOfResult.onSheetGone(Signal(false))
		end)
	end
	return {
		menu = p1.createChild(FilterMenuContentModule.definition, SignalsModule.createComputed(function(p2)
			-- upvalues: Filter (copy), t (upval), Signal (copy), SelectedOptionId (copy), Signal2 (copy), PayloadOfResult (copy)
			return {
				title = if Filter == nil then "" else Filter.filterDisplayName,
				options = if Filter == nil then t else Filter.filterOptions,
				selectedOptionId = Signal(p2),
				isApplyEnabled = Signal(p2) ~= SelectedOptionId,
				onSelectedOptionChanged = function(p3)
					-- upvalues: Signal2 (upval)
					Signal2(p3)
				end,
				onApply = function()
					-- upvalues: PayloadOfResult (upval), Signal (upval)
					if PayloadOfResult ~= nil then
						PayloadOfResult.apply(Signal(false))
					end
				end,
				onClose = function()
					-- upvalues: PayloadOfResult (upval)
					if PayloadOfResult ~= nil then
						PayloadOfResult.close()
					end
				end
			}
		end))
	}
end