local SortMenuSheet = require(script:FindFirstAncestor("GameSortMenu").Parent.GameFilters.Generated.GameFiltersSheetRoutes).SortMenuSheet

return function(p1)
	-- upvalues: SortMenuSheet (copy)
	local EntryKey = p1.entryKey
	local PayloadOfResult = if EntryKey == nil then nil else SortMenuSheet.payloadOf(EntryKey)
	
	return {
		items = function(p2)
			-- upvalues: PayloadOfResult (copy)
			return if PayloadOfResult == nil then {} else PayloadOfResult.items(p2)
		end,
		selectedSortId = function(p2)
			-- upvalues: PayloadOfResult (copy)
			return if PayloadOfResult == nil then nil else PayloadOfResult.selectedSortId(p2)
		end,
		onItemChanged = function(p2)
			-- upvalues: PayloadOfResult (copy)
			if PayloadOfResult ~= nil then
				PayloadOfResult.onItemChanged(p2)
			end
		end
	}
end