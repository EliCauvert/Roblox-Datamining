local Friends = script:FindFirstAncestor("Friends")
local Parent = Friends.Parent

return function(p1, p2)
	-- upvalues: Parent (copy), Friends (copy)
	local PromiseModule = require(Parent.Promise)
	local UserIdResult = p1.identity.userId(false)
	
	if UserIdResult == nil then
		return PromiseModule.reject("GetOnlineFriends called with nil userId")
	else
		local Formatted = string.format("friends-sort-%s", game:GetService("HttpService"):GenerateGUID(false))
		local IdentityCheckResult = p2.identityCheck()
		
		return require(Friends.Generated.FriendsRequests).GetOnlineFriends({ userId = tostring(UserIdResult), requestId = Formatted }):andThen(function(Result)
			-- upvalues: p1 (copy), UserIdResult (copy), IdentityCheckResult (copy), Friends (upval), Formatted (copy), p2 (copy)
			if p1.identity.userId(false) ~= UserIdResult or not IdentityCheckResult() then
				return nil
			end
			if Result ~= nil then
				local List = {}
				local Data = if type(Result) == "table" and type(Result.data) == "table" then Result.data else {}
				for _, entry in Data do
					if type(entry) == "table" and entry.id ~= nil then
						table.insert(List, (tostring(entry.id)))
					end
				end
				require(Friends.FriendsAnalytics).sendFriendsSortFeGetAllOnlineFriendsResponse({
					sortType = "Carousel",
					requestId = Formatted,
					friendIds = table.concat(List, ",")
				})
			end
			p2.applyResponse(Result)
			
			return Result
		end)
	end
end