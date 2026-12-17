local AppChat = script:FindFirstAncestor("AppChat")
local CryoModule = require(AppChat.Parent.Cryo)
local SearchFilterPredicateFunction = require(AppChat.SocialLibraries).Utils.searchFilterPredicate

return function(p1)
	-- upvalues: CryoModule (copy), SearchFilterPredicateFunction (copy)
	local FilterText = p1.filterText
	local ItemList = p1.itemList
	
	return if p1.isSearchActive then { filteredItemList = ItemList } else {
		filteredItemList = CryoModule.List.filter(ItemList, function(p2)
			-- upvalues: SearchFilterPredicateFunction (upval), FilterText (copy)
			return SearchFilterPredicateFunction(FilterText, p2.title)
		end)
	}
end