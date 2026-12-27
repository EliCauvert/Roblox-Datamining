local FriendsRodux = script:FindFirstAncestor("FriendsRodux")
local RoduxModule = require(FriendsRodux.Parent.Rodux)
local _ = require(FriendsRodux.roduxFriendsTypes)
local config = { count = nil, requestsById = nil, lastCursor = nil }

local function parkTrailingScores(p1, List)
	local t = {}
	
	for _, value in ipairs(List) do
		t[tostring(value.id)] = true
	end
	local List1 = {}
	local RequestsById = if p1 and p1.requestsById then p1.requestsById else {}
	for UserId, Score in pairs(RequestsById) do
		if not t[UserId] then
			table.insert(List1, { userId = UserId, score = Score })
		end
	end
	table.sort(List1, function(A, B): boolean
		return A.score < B.score
	end)
	local t1 = {}
	
	for i, value1 in ipairs(List1) do
		t1[value1.userId] = #List + i
	end
	return t1, #List1
end

return function(p2)
	-- upvalues: RoduxModule (copy), config (copy), parkTrailingScores (copy)
	return RoduxModule.createReducer(config, {
		[p2.friendsNetworking.GetFriendRequests.Succeeded.name] = function(p3, p4)
			-- upvalues: parkTrailingScores (upval)
			local v1 = 0
			local v2 = p3
			
			if p4.queryArgs and p4.queryArgs.cursor == nil then
				local ParkTrailingScoresResult, ParkTrailingScoresResult2 = parkTrailingScores(p3, p4.responseBody.data)
				v2 = { requestsById = ParkTrailingScoresResult }
				v1 = ParkTrailingScoresResult2
			end
			local v3 = v2
			local Count = v3.count or 0
			local RequestsById = if v3.requestsById then v3.requestsById else {}
			local Data = p4.responseBody.data
			local NextPageCursor = p4.responseBody.nextPageCursor
			
			if NextPageCursor == v3.lastCursor and NextPageCursor ~= nil then
				return v3
			end
			for i, entry in ipairs(Data) do
				local NewCount = Count + i
				
				if not RequestsById[tostring(entry.id)] then
					RequestsById[tostring(entry.id)] = NewCount
				end
			end
			return {
				count = Count + #Data + v1,
				lastCursor = NextPageCursor,
				requestsById = RequestsById
			}
		end
	})
end