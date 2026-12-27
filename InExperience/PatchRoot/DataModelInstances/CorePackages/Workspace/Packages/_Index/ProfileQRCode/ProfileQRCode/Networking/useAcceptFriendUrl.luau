local GetResult = require(script:FindFirstAncestor("ProfileQRCode").Parent.DataHydration).Friends.FriendsStore.get()

return function()
	-- upvalues: GetResult (copy)
	return function(_, p1)
		-- upvalues: GetResult (upval)
		return GetResult.AcceptFriendRequest(p1)
	end
end