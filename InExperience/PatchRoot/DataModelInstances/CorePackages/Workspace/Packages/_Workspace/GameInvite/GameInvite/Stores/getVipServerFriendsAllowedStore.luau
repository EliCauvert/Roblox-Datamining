-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local GameInvite = script:FindFirstAncestor("GameInvite")
local SignalsModule = require(GameInvite.Parent.Signals)
local CreateVipServerFriendsAllowedStoreModule = require(GameInvite.Stores.createVipServerFriendsAllowedStore)

return SignalsModule.createComputed(function()
	-- upvalues: CreateVipServerFriendsAllowedStoreModule (copy)
	return CreateVipServerFriendsAllowedStoreModule()
end)