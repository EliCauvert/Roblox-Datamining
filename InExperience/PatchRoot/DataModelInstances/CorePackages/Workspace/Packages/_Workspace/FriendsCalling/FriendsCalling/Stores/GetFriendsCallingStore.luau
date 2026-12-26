-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local FriendsCallingService = game:GetService("FriendsCallingService")
local SignalsModule = require(script:FindFirstAncestor("FriendsCalling").Parent.Signals)
local CreateFriendsCallingStoreModule = require(script.createFriendsCallingStore)

return SignalsModule.createComputed(function()
	-- upvalues: CreateFriendsCallingStoreModule (copy), FriendsCallingService (copy)
	return CreateFriendsCallingStoreModule(FriendsCallingService)
end)