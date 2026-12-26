-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local GetResult = require(script:FindFirstAncestor("ProfileQRCode").Parent.DataHydration).Friends.FriendsStore.get()

return function()
	-- upvalues: GetResult (copy)
	return function(_, p1)
		-- upvalues: GetResult (upval)
		return GetResult.AcceptFriendRequest(p1)
	end
end