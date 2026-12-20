local Parent = script:FindFirstAncestor("FriendsDev").Parent.Parent
local CreateFakeHostModule = require(Parent.Dev.HostDev.createFakeHost)

return table.freeze({
	Friendships = function(p1, p2)
		-- upvalues: Parent (copy), CreateFakeHostModule (copy)
		local CreateResult = require(Parent.Friends.Generated.StateStores.FriendshipsStateStore).create(CreateFakeHostModule())
		local P0 = p1 or {}
		for Text, value in P0 do
			if Text ~= "friendStatus" and Text ~= "friends" then
				CreateResult["set" .. string.upper((string.sub(Text, 1, 1))) .. string.sub(Text, 2)](value)
			end
		end
		if p1 ~= nil and p1.friendStatus ~= nil then
			local FriendStatus = p1.friendStatus
			CreateResult.friendStatusMap.update(function(p3)
				-- upvalues: FriendStatus (copy)
				for i, value in FriendStatus do
					p3[i] = value
				end
			end)
		end
		if p1 ~= nil and p1.friends ~= nil then
			local Friends = p1.friends
			CreateResult.friendsMap.update(function(p3)
				-- upvalues: Friends (copy)
				for i, friend in Friends do
					p3[i] = friend
				end
			end)
		end
		local Copy = table.clone(CreateResult)
		local P1 = p2 or {}
		for i, value1 in P1 do
			Copy[i] = value1
		end
		return Copy
	end
})