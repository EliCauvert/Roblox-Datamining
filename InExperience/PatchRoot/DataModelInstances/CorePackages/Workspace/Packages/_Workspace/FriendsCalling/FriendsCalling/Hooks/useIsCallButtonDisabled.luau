-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local FriendsCalling = script:FindFirstAncestor("FriendsCalling")
local SignalsReactModule = require(FriendsCalling.Parent.SignalsReact)
local FFlagFriendsCallingCallPipModule = require(FriendsCalling.Flags.FFlagFriendsCallingCallPip)
local FFlagFriendsCallingPipRequiresCallIdModule = require(FriendsCalling.Flags.FFlagFriendsCallingPipRequiresCallId)
local GetFriendsCallingStoreModule = require(FriendsCalling.Stores.GetFriendsCallingStore)
local UseIsCallPipShownModule = require(FriendsCalling.Hooks.useIsCallPipShown)
local UseSignalStateFunction = SignalsReactModule.useSignalState

return function()
	-- upvalues: FFlagFriendsCallingPipRequiresCallIdModule (copy), FFlagFriendsCallingCallPipModule (copy), UseSignalStateFunction (copy), GetFriendsCallingStoreModule (copy), UseIsCallPipShownModule (copy)
	if FFlagFriendsCallingPipRequiresCallIdModule and FFlagFriendsCallingCallPipModule then
		return UseSignalStateFunction(GetFriendsCallingStoreModule(false).getHasCall)
	else
		return UseIsCallPipShownModule()
	end
end