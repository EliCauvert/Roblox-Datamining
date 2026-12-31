local ExpChat = script:FindFirstAncestor("ExpChat")
local CreateMessagesStoreModule = require(script.createMessagesStore)

return require(ExpChat.Parent.Signals).createComputed(function()
	-- upvalues: ExpChat (copy), CreateMessagesStoreModule (copy)
	return CreateMessagesStoreModule(require(ExpChat.Stores.GetGlobalMutedUsersStore)(false).getMutedGlobalUserIds)
end)