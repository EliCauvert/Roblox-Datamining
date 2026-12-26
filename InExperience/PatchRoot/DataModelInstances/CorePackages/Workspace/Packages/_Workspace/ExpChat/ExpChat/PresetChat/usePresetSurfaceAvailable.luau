-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local ExpChat = script:FindFirstAncestor("ExpChat")
local SignalsReactModule = require(ExpChat.Parent.SignalsReact)
local GetPresetChatStoreModule = require(ExpChat.Stores.GetPresetChatStore)
local FFlagExpChatUniverseChatPresetEnabledModule = require(ExpChat.Flags.FFlagExpChatUniverseChatPresetEnabled)
local ConstantsModule = require(ExpChat.PresetChat.Constants)

return function(p1)
	-- upvalues: GetPresetChatStoreModule (copy), SignalsReactModule (copy), ConstantsModule (copy), FFlagExpChatUniverseChatPresetEnabledModule (copy)
	local PresetChatStoreModule = GetPresetChatStoreModule(false)
	local UseSignalStateResult = SignalsReactModule.useSignalState(PresetChatStoreModule.getIsEnabled)
	local UseSignalStateResult1 = SignalsReactModule.useSignalState(PresetChatStoreModule.getAccessLevel)
	
	return if UseSignalStateResult and UseSignalStateResult1 == ConstantsModule.AccessLevel.Enabled then p1 ~= nil or FFlagExpChatUniverseChatPresetEnabledModule else false
end