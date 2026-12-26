-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local RoduxModule = require(script:FindFirstAncestor("RoduxFriends").Parent.Rodux)
local T = {}

return function(p1)
	-- upvalues: RoduxModule (copy), T (copy)
	return RoduxModule.createReducer(T, {
		[p1.friendsNetworking.GetFriendRequests.Succeeded.name] = function(p2, p3)
			local p4 = p2 or {}
			local Count = p4.count or 0
			local RequestsById = p4.requestsById or {}
			local Data = p3.responseBody.data
			local NextPageCursor = p3.responseBody.nextPageCursor
			
			if NextPageCursor == p4.lastCursor and NextPageCursor ~= nil then
				return p4
			end
			for i, Entry in ipairs(Data) do
				local NewCount = Count + i
				
				if not RequestsById[tostring(Entry.id)] then
					RequestsById[tostring(Entry.id)] = NewCount
				end
			end
			return {
				count = Count + #Data,
				lastCursor = NextPageCursor,
				requestsById = RequestsById
			}
		end
	})
end