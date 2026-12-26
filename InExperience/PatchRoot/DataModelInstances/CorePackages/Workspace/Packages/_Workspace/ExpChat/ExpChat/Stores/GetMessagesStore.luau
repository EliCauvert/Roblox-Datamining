-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local ExpChat = script:FindFirstAncestor("ExpChat")
local SignalsModule = require(ExpChat.Parent.Signals)
local CreateMessagesStoreModule = require(script.createMessagesStore)
local FFlagExpChatUseChatMuteStoreModule = require(ExpChat.Flags.FFlagExpChatUseChatMuteStore)

return SignalsModule.createComputed(function()
	-- upvalues: FFlagExpChatUseChatMuteStoreModule (copy), ExpChat (copy), CreateMessagesStoreModule (copy)
	return CreateMessagesStoreModule(if FFlagExpChatUseChatMuteStoreModule then require(ExpChat.Stores.GetGlobalMutedUsersStore)(false).getMutedGlobalUserIds else nil)
end)