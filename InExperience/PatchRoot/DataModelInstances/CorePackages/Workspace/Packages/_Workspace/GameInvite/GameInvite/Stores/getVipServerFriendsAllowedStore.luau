local GameInvite = script:FindFirstAncestor("GameInvite")
local CreateVipServerFriendsAllowedStoreModule = require(GameInvite.Stores.createVipServerFriendsAllowedStore)

return require(GameInvite.Parent.Signals).createComputed(function()
	-- upvalues: CreateVipServerFriendsAllowedStoreModule (copy)
	return CreateVipServerFriendsAllowedStoreModule()
end)