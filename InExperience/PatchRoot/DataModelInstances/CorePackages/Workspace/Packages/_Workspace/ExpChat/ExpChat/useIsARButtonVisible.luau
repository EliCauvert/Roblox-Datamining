-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local ExpChat = script:FindFirstAncestor("ExpChat")
local SignalsReactModule = require(ExpChat.Parent.SignalsReact)
local GetChatStatusStoreModule = require(ExpChat.Stores.GetChatStatusStore)
local GetPresetChatStoreModule = require(ExpChat.Stores.GetPresetChatStore)
local GetIsARButtonVisibleModule = require(ExpChat.getIsARButtonVisible)

return function()
	-- upvalues: GetChatStatusStoreModule (copy), SignalsReactModule (copy), GetPresetChatStoreModule (copy), GetIsARButtonVisibleModule (copy)
	local UseSignalStateResult = SignalsReactModule.useSignalState(GetChatStatusStoreModule(false).getChatStatus)
	local PresetChatStoreModule = GetPresetChatStoreModule(false)
	
	return GetIsARButtonVisibleModule(UseSignalStateResult, SignalsReactModule.useSignalState(PresetChatStoreModule.getIsEnabled), (SignalsReactModule.useSignalState(PresetChatStoreModule.getAccessLevel)))
end