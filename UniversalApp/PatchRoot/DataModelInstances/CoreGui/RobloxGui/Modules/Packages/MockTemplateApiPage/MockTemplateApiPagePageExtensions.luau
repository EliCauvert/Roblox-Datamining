local _ = script:FindFirstAncestor("MockTemplateApiPage").Parent

return {
	buildEntry = function(Callback, _)
		local CallbackResult = Callback(false)
		local SortMetadata = if CallbackResult then CallbackResult.sortMetadata else nil
		
		if type(SortMetadata) ~= "table" then
			return nil
		end
		local Entry_map = {}
		local Entry_order = {}
		
		for _, value in SortMetadata do
			if type(value) == "table" then
				local SortId = value.sortId
				local SortDisplayName = value.sortDisplayName
				
				if type(SortId) == "string" and type(SortDisplayName) == "string" then
					Entry_map[SortId] = {
						roblox_component = "SelectorOption",
						display_name = SortDisplayName,
						id = SortId
					}
					table.insert(Entry_order, SortId)
				end
			end
		end
		return {
			robloxComponentType = "HomeSortDetailFeed",
			identifier = "mock_template_api_feed",
			componentInputData = { entry_map = Entry_map, entry_order = Entry_order }
		}
	end,
	onEntryFailed = function(_, _) end
}