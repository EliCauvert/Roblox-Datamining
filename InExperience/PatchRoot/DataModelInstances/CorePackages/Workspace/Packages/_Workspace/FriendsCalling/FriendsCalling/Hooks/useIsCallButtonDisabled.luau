local FriendsCalling = script:FindFirstAncestor("FriendsCalling")
local FFlagFriendsCallingCallPipModule = require(FriendsCalling.Flags.FFlagFriendsCallingCallPip)
local FFlagFriendsCallingPipRequiresCallIdModule = require(FriendsCalling.Flags.FFlagFriendsCallingPipRequiresCallId)
local GetFriendsCallingStoreModule = require(FriendsCalling.Stores.GetFriendsCallingStore)
local UseIsCallPipShownModule = require(FriendsCalling.Hooks.useIsCallPipShown)
local UseSignalStateFunction = require(FriendsCalling.Parent.SignalsReact).useSignalState

return function()
	-- upvalues: FFlagFriendsCallingPipRequiresCallIdModule (copy), FFlagFriendsCallingCallPipModule (copy), UseSignalStateFunction (copy), GetFriendsCallingStoreModule (copy), UseIsCallPipShownModule (copy)
	return if FFlagFriendsCallingPipRequiresCallIdModule and FFlagFriendsCallingCallPipModule then UseSignalStateFunction(GetFriendsCallingStoreModule(false).getHasCall) else UseIsCallPipShownModule()
end