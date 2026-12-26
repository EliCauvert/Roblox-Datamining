-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local Llama = require(script:FindFirstAncestor("FriendsLanding").dependencies).llama

return function(p1)
	-- upvalues: Llama (copy)
	local List = {}
	local List1 = {}
	local List2 = {}
	local List3 = {}
	
	for i, Entry in pairs(p1.responseBody.data) do
		table.insert(List, table.concat(Llama.List.map(Entry.mutualFriendsList, function(p2)
			return p2
		end), ","))
		table.insert(List1, if Entry.friendRequest.sourceUniverseId then Entry.friendRequest.sourceUniverseId else 0)
		table.insert(List2, Entry.friendRequest.senderId)
		table.insert(List3, i)
	end
	return {
		page = "friendRequests",
		requestingUserId = table.concat(List2, ","),
		gamesContext = table.concat(List1, ","),
		absPosition = table.concat(List3, ","),
		mutualFriendsContext = table.concat(List, ";")
	}
end