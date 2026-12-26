-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local FriendsCalling = script:FindFirstAncestor("FriendsCalling")
local Parent = FriendsCalling.Parent
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local FFlagFriendsCallingCallPipModule = require(FriendsCalling.Flags.FFlagFriendsCallingCallPip)
local FFlagFriendsCallingPipRequiresCallIdModule = require(FriendsCalling.Flags.FFlagFriendsCallingPipRequiresCallId)
local GetFriendsCallingStoreModule = require(FriendsCalling.Stores.GetFriendsCallingStore)
local UseSignalStateFunction = SignalsReactModule.useSignalState
local Signal = SignalsModule.createSignal(false)

return function()
	-- upvalues: FFlagFriendsCallingPipRequiresCallIdModule (copy), FFlagFriendsCallingCallPipModule (copy), UseSignalStateFunction (copy), GetFriendsCallingStoreModule (copy), Signal (copy)
	if FFlagFriendsCallingPipRequiresCallIdModule and FFlagFriendsCallingCallPipModule then
		local UseSignalStateResult = UseSignalStateFunction(GetFriendsCallingStoreModule(false).getCallId)
		
		return UseSignalStateResult ~= nil and UseSignalStateResult ~= ""
	else
		return UseSignalStateFunction(if FFlagFriendsCallingCallPipModule then GetFriendsCallingStoreModule(false).getHasCall else Signal)
	end
end