local Frozen = table.freeze({ Rich = 0, Keyword = 1 })

return table.freeze({
	EntryType = Frozen,
	getNameAndType = function(p1)
		-- upvalues: Frozen (copy)
		if p1.type == Frozen.Keyword then
			return p1.searchQuery, "kwd"
		elseif p1.type == Frozen.Rich and p1.canonicalTitle ~= nil then
			return p1.canonicalTitle, "rich"
		else
			return "unknown", "unknown"
		end
	end,
	convertSuggestionsToString = function(List): string
		-- upvalues: Frozen (copy)
		local List1 = {}
		
		for _, value in List do
			local SearchQuery = nil
			local v1 = nil
			if value.type == Frozen.Keyword then
				SearchQuery = value.searchQuery
				v1 = "kwd"
			elseif value.type == Frozen.Rich and value.canonicalTitle ~= nil then
				SearchQuery = value.canonicalTitle
				v1 = "rich"
			else
				SearchQuery = "unknown"
				v1 = "unknown"
			end
			table.insert(List1, `{SearchQuery}|{v1}`)
		end
		return table.concat(List1, ",")
	end
})