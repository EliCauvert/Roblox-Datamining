local ToSearchSafetyResourceModule = require(script:FindFirstAncestor("SearchGamesPage").Parent.OmniFeedSduiMapper.toSearchSafetyResource)

local function _(p1)
	if typeof(p1) == "table" then
		local Contents = p1.contents
		local Content = if typeof(Contents) == "table" then Contents[1] else nil
		
		return if typeof(Content) == "table" then Content else nil
	else
		return nil
	end
end

local _ = function(p1): boolean
	return tonumber(p1.universeId) ~= nil
end

return function(p1)
	-- upvalues: ToSearchSafetyResourceModule (copy)
	if typeof(p1.searchResults) ~= "table" then
		return nil
	end
	local List = {}
	local Count = 0
	
	for i, searchResult in p1.searchResults do
		local v1 = nil
		if typeof(searchResult) == "table" then
			local Contents = searchResult.contents
			local Content = if typeof(Contents) == "table" then Contents[1] else nil
			v1 = if typeof(Content) == "table" then Content else nil
		else
			v1 = nil
		end
		local ContentGroupType = if typeof(searchResult) == "table" then searchResult.contentGroupType else nil
		local TopicId = if typeof(searchResult) == "table" then searchResult.topicId else nil
		
		if v1 ~= nil and ContentGroupType == "Game" and tonumber(v1.universeId) ~= nil then
			Count += 1
			table.insert(List, {
				kind = "game",
				id = `game_{i}`,
				universeId = tonumber(v1.universeId),
				emphasis = Count == 1 and v1.emphasis == true
			})
		elseif v1 ~= nil and ContentGroupType == "Text" and v1.contentType == "Text" then
			local Name = v1.name
			
			if typeof(Name) == "string" then
				table.insert(List, {
					kind = "text",
					id = `text_{if typeof(TopicId) == "string" then TopicId else tostring(i)}`,
					text = Name,
					safetyResource = ToSearchSafetyResourceModule(v1)
				})
			end
		end
	end
	local NextPageToken = p1.nextPageToken
	
	return {
		groups = List,
		nextPageToken = if typeof(NextPageToken) == "string" and NextPageToken ~= "" then NextPageToken else nil
	}
end