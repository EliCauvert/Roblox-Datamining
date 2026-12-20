local Parent = script:FindFirstAncestor("SearchResultsPage").Parent
local SduiErrorsModule = require(Parent.SduiBuilder.SduiErrors)
local GetSduiLoggerFunction = require(Parent.SduiBuilder.lazySduiModules).getSduiLogger

local function _(List): boolean
	if type(List) ~= "table" then
		return false
	end
	for _ in List do
		return true
	end
	return false
end

return {
	dataKey = function(p1): string
		return `SearchPage-{p1.topResultsSearchUuid}`
	end,
	isStub = function(p1): boolean
		return p1.searchKeyword == ""
	end,
	isEmpty = function(Callback): boolean
		-- upvalues: GetSduiLoggerFunction (copy), SduiErrorsModule (copy)
		local SearchResultsFeed = Callback("search_results_feed")
		
		if type(SearchResultsFeed) ~= "table" then
			return false
		end
		local EntryOrder = SearchResultsFeed.entry_order
		local EntryMap = SearchResultsFeed.entry_map
		local Flag = nil
		
		if type(EntryMap) == "table" then
			Flag = false
			
			for _ in EntryMap do
				Flag = true
				break
			end
		else
			Flag = false
		end
		if EntryOrder == nil then
			return not Flag
		end
		local Flag1 = nil
		if type(EntryOrder) == "table" then
			Flag1 = false
			
			for _ in EntryOrder do
				Flag1 = true
				break
			end
		else
			Flag1 = false
		end
		if Flag1 ~= Flag then
			GetSduiLoggerFunction().reportError(SduiErrorsModule.SduiErrorType.InvalidFeedInResponse, {
				message = "SDUI search results feed empty with mismatched entry_order/entry_map",
				name = "useIsSearchResultsPageEmpty"
			}, "SearchPage")
		end
		return not Flag1 or not Flag
	end
}