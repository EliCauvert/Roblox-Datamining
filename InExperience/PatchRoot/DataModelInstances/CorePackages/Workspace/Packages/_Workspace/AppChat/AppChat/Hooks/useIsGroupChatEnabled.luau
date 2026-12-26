-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local UseSelectorFunction = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local UseSignalStateFunction = require(Parent.SignalsReact).useSignalState
local GetDeepValueModule = require(AppChat.Utils.getDeepValue)
local GetFriendsChatSettingsStoreModule = require(AppChat.Stores.GetFriendsChatSettingsStore)
local FFlagAppChatUseSignalsForChatSettingsModule = require(AppChat.Flags.FFlagAppChatUseSignalsForChatSettings)

return function()
	-- upvalues: FFlagAppChatUseSignalsForChatSettingsModule (copy), UseSignalStateFunction (copy), GetFriendsChatSettingsStoreModule (copy), UseSelectorFunction (copy), GetDeepValueModule (copy)
	if FFlagAppChatUseSignalsForChatSettingsModule then
		return UseSignalStateFunction(GetFriendsChatSettingsStoreModule(false).getGroupChatEnabled)
	else
		return UseSelectorFunction(function(p1)
			-- upvalues: GetDeepValueModule (upval)
			return GetDeepValueModule(p1, "ChatAppReducer.ChatSettings.groupChatEnabled") or false
		end)
	end
end