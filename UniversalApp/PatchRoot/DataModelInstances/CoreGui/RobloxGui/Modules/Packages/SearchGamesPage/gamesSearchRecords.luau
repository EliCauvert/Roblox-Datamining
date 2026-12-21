local _ = script:FindFirstAncestor("SearchGamesPage").Parent

return function(p1)
	local t = {}
	local t1 = {}
	
	if typeof(p1.searchResults) ~= "table" then
		return t, t1
	end
	for _, searchResult in p1.searchResults do
		local v1 = if typeof(searchResult) == "table" then searchResult else nil
		local Contents = if v1 == nil or v1.contentGroupType ~= "Game" then nil else v1.contents
		local Content = if typeof(Contents) == "table" then Contents[1] else nil
		
		if typeof(Content) == "table" then
			local Number: number? = tonumber(Content.universeId)
			local RootPlaceId = Content.rootPlaceId
			
			if Number ~= nil and (typeof(RootPlaceId) == "number" or typeof(RootPlaceId) == "string") then
				local Text = tostring(Number)
				t[Text] = {
					id = Number,
					name = if typeof(Content.name) == "string" then Content.name else nil,
					rootPlaceId = RootPlaceId,
					playerCount = if typeof(Content.playerCount) == "number" then Content.playerCount else nil
				}
				
				if typeof(Content.totalUpVotes) == "number" and typeof(Content.totalDownVotes) == "number" then
					t1[Text] = {
						upVotes = Content.totalUpVotes,
						downVotes = Content.totalDownVotes
					}
				end
			end
		end
	end
	return t, t1
end