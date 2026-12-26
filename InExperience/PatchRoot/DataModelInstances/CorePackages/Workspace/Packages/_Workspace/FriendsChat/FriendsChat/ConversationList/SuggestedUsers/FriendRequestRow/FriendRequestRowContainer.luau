-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Parent = script:FindFirstAncestor("FriendsChat").Parent
local FriendRequestsModule = require(Parent.FriendRequests)
local ReactModule = require(Parent.React)
local UseFriendRequestRowViewModelModule = require(script.Parent.useFriendRequestRowViewModel)

return function(p1)
	-- upvalues: UseFriendRequestRowViewModelModule (copy), ReactModule (copy), FriendRequestsModule (copy)
	return ReactModule.createElement(FriendRequestsModule.FriendRequestRow, (UseFriendRequestRowViewModelModule(p1)))
end