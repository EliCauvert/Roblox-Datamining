local _ = script:FindFirstAncestor("SearchLanding").Parent

local function objectsOf(Games)
	local List = {}
	
	if typeof(Games) == "table" then
		for _, _game in Games do
			if typeof(_game) == "table" then
				table.insert(List, _game)
			end
		end
	end
	return List
end

local function gamesOf(p1)
	-- upvalues: objectsOf (copy)
	local List = {}
	
	for _, value in objectsOf(p1.games) do
		local Number: number? = tonumber(value.universeId)
		local RootPlaceId = value.rootPlaceId
		
		if Number ~= nil and (typeof(RootPlaceId) == "number" or typeof(RootPlaceId) == "string") then
			table.insert(List, { universeId = Number })
		end
	end
	return List
end

local function queriesOf(p2)
	-- upvalues: objectsOf (copy)
	local List = {}
	
	for _, value in objectsOf(p2.queries) do
		local Query = value.query
		
		if typeof(Query) == "string" and Query ~= "" then
			table.insert(List, Query)
		end
	end
	return List
end

local function _(p3): boolean
	local TopicLayoutData = p3.topicLayoutData
	
	return typeof(TopicLayoutData) == "table" and TopicLayoutData.hideSeeAll == "true"
end

return function(p3)
	-- upvalues: objectsOf (copy), gamesOf (copy), queriesOf (copy)
	if typeof(p3.sorts) ~= "table" then
		return nil
	end
	local List = {}
	
	for _, value in objectsOf(p3.sorts) do
		local SortId = value.sortId
		local SortDisplayName = value.sortDisplayName
		
		if typeof(SortId) == "string" then
			if value.contentType == "Game" then
				local TopicLayoutData = value.topicLayoutData
				table.insert(List, {
					kind = "tiles",
					id = SortId,
					title = if typeof(SortDisplayName) == "string" then SortDisplayName else "",
					linkPath = if typeof(value.linkPath) == "string" and value.linkPath ~= "" then value.linkPath else nil,
					hideSeeAll = typeof(TopicLayoutData) == "table" and TopicLayoutData.hideSeeAll == "true",
					games = gamesOf(value)
				})
			elseif value.contentType == "TrendingSearches" then
				table.insert(List, {
					kind = "pills",
					id = SortId,
					title = if typeof(SortDisplayName) == "string" then SortDisplayName else "",
					queries = queriesOf(value)
				})
			end
		end
	end
	return { nextPageToken = nil, groups = List }
end