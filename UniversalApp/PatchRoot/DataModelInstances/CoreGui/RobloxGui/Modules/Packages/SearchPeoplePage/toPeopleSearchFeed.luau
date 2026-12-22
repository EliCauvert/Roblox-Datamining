local ToSearchSafetyResourceModule = require(script:FindFirstAncestor("SearchPeoplePage").Parent.OmniFeedSduiMapper.toSearchSafetyResource)
local PeopleSearchUsersModule = require(script.Parent.peopleSearchUsers)

return function(p1)
	-- upvalues: PeopleSearchUsersModule (copy), ToSearchSafetyResourceModule (copy)
	local PeopleSearchUsersModuleResult = PeopleSearchUsersModule(p1)
	local Groups = {}
	local Hotline = PeopleSearchUsersModuleResult.hotline
	
	if PeopleSearchUsersModuleResult.isHotline then
		local Content = if Hotline == nil then nil else Hotline.contents[1]
		local Name = if Content == nil then nil else Content.name
		
		if Hotline ~= nil and Content ~= nil and typeof(Name) == "string" then
			local TopicId = Hotline.topicId
			table.insert(Groups, {
				kind = "text",
				id = `text_{if typeof(TopicId) == "string" then TopicId else "1"}`,
				text = Name,
				safetyResource = ToSearchSafetyResourceModule(Content)
			})
		end
		return { groups = Groups }
	else
		for i, user in PeopleSearchUsersModuleResult.users do
			table.insert(Groups, {
				kind = "user",
				id = `user_{i}`,
				userId = user.userId,
				isPreviousUsernameMatch = user.isPreviousUsernameMatch
			})
		end
		local NextPageToken = p1.nextPageToken
		local PaginationMethod = p1.paginationMethod
		
		return {
			groups = Groups,
			nextPageToken = if typeof(NextPageToken) == "string" and NextPageToken ~= "" then NextPageToken else nil,
			paginationMethod = if typeof(PaginationMethod) == "string" then PaginationMethod else nil
		}
	end
end