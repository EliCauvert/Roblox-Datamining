local _ = script:FindFirstAncestor("SearchPeoplePage").Parent

local function decodeUser(p1)
	if typeof(p1) == "table" then
		local ContentId = p1.contentId
		local Username = p1.username
		local DisplayName = p1.displayName
		
		return if p1.contentType == "User" and typeof(ContentId) == "number" and typeof(Username) == "string" and typeof(DisplayName) == "string" then {
			userId = ContentId,
			username = Username,
			displayName = DisplayName,
			isPreviousUsernameMatch = p1.isPreviousUsernameMatch == true or nil
		} else nil
	else
		return nil
	end
end

return function(p1)
	-- upvalues: decodeUser (copy)
	local SearchResult = (if typeof(p1.searchResults) == "table" then p1.searchResults else {})[1]
	local SearchResult1 = if typeof(SearchResult) == "table" then SearchResult else nil
	local Contents = if SearchResult1 == nil or typeof(SearchResult1.contents) ~= "table" then nil else SearchResult1.contents
	local Users = {}
	
	if SearchResult1 ~= nil and SearchResult1.contentGroupType == "Text" then
		local Content = if Contents == nil then nil else Contents[1]
		local IsText: boolean = SearchResult1.topicId == "HotlineSearchText" and typeof(Content) == "table" and Content.contentType == "Text"
		
		return {
			isHotline = true,
			hotline = if IsText then SearchResult1 else nil,
			users = Users
		}
	end
	local T = if Contents == nil then {} else Contents
	for _, value in T do
		local DecodeUserResult = decodeUser(value)
		
		if DecodeUserResult ~= nil then
			table.insert(Users, DecodeUserResult)
		end
	end
	return { users = Users }
end