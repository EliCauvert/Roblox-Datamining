-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local FriendsCalling = script:FindFirstAncestor("FriendsCalling")
local SignalsModule = require(FriendsCalling.Parent.Signals)
local GetFriendsCallingStoreModule = require(FriendsCalling.Stores.GetFriendsCallingStore)
local GetLocalUserIdModule = require(FriendsCalling.Utils.getLocalUserId)
local CreateRecentCallsStoreModule = require(script.createRecentCallsStore)

return SignalsModule.createComputed(function()
	-- upvalues: CreateRecentCallsStoreModule (copy), GetFriendsCallingStoreModule (copy), GetLocalUserIdModule (copy)
	return CreateRecentCallsStoreModule(GetFriendsCallingStoreModule(false).getCalls, game:GetService("CallingService"), GetLocalUserIdModule)
end)