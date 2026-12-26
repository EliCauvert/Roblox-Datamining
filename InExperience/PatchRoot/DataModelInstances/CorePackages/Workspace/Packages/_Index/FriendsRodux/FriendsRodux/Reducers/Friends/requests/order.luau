-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.0ms ]]

local FriendsRodux = script:FindFirstAncestor("FriendsRodux")
local RoduxModule = require(FriendsRodux.Parent.Rodux)
local _ = require(FriendsRodux.roduxFriendsTypes)
local Config = { count = nil, requestsById = nil, lastCursor = nil }

local function parkTrailingScores(p1, List)
	local T = {}
	
	for _, Value in ipairs(List) do
		T[tostring(Value.id)] = true
	end
	local List1 = {}
	
	for UserId, Score in pairs(if p1 and p1.requestsById then p1.requestsById else {}) do
		if not T[UserId] then
			table.insert(List1, { userId = UserId, score = Score })
		end
	end
	table.sort(List1, function(A, B): boolean
		return A.score < B.score
	end)
	local T1 = {}
	
	for i, Value1 in ipairs(List1) do
		T1[Value1.userId] = #List + i
	end
	return T1, #List1
end

return function(p2)
	-- upvalues: RoduxModule (copy), Config (copy), parkTrailingScores (copy)
	return RoduxModule.createReducer(Config, {
		[p2.friendsNetworking.GetFriendRequests.Succeeded.name] = function(p3, p4)
			-- upvalues: parkTrailingScores (upval)
			local A = 0
			local v1 = p3
			
			if p4.queryArgs and p4.queryArgs.cursor == nil then
				local ParkTrailingScoresResult, ParkTrailingScoresResult2 = parkTrailingScores(p3, p4.responseBody.data)
				v1 = { requestsById = ParkTrailingScoresResult }
				A = ParkTrailingScoresResult2
			end
			local v2 = v1
			local Count = v2.count or 0
			local RequestsById = if v2.requestsById then v2.requestsById else {}
			local Data = p4.responseBody.data
			local NextPageCursor = p4.responseBody.nextPageCursor
			
			if NextPageCursor == v2.lastCursor and NextPageCursor ~= nil then
				return v2
			end
			for i, Entry in ipairs(Data) do
				local NewCount = Count + i
				
				if not RequestsById[tostring(Entry.id)] then
					RequestsById[tostring(Entry.id)] = NewCount
				end
			end
			return {
				count = Count + #Data + A,
				lastCursor = NextPageCursor,
				requestsById = RequestsById
			}
		end
	})
end