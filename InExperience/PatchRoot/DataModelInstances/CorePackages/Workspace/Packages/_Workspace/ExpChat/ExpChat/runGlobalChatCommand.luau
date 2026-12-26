-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local ExpChatSharedModule = require(Parent.ExpChatShared)
local SharedFlagsModule = require(Parent.SharedFlags)
local GetMessagesStoreModule = require(ExpChat.Stores.GetMessagesStore)
local GetChannelTabsStoreModule = require(ExpChat.Stores.GetChannelTabsStore)
local FFlagExpChatUseChannelTabsStore = SharedFlagsModule.FFlagExpChatUseChannelTabsStore
local Context = ExpChatSharedModule.context
local GlobalCommands = ExpChatSharedModule.GlobalCommands
local NewResult = ExpChatSharedModule.Logger:new("ExpChat/" .. script.Name)

return function(Text: string, p1): boolean
	-- upvalues: Context (copy), NewResult (copy), GlobalCommands (copy), GetMessagesStoreModule (copy), FFlagExpChatUseChannelTabsStore (copy), GetChannelTabsStoreModule (copy)
	if not Context.translator then
		NewResult:warning("context.translator is nil, cannot execute command")
		
		return false
	end
	for _, Value in ipairs(GlobalCommands.getGlobalEnabledCommands()) do
		for _, Alia in ipairs(Value.alias) do
			if Text == Alia or string.find(Text, "^" .. Alia .. "%s") ~= nil then
				local ClientRunResult = Value.clientRun(Context.store, p1, Text, Context)
				
				if ClientRunResult ~= nil then
					local Key = ClientRunResult.key
					local FormatByKeyResult = nil
					
					if type(Key) == "string" and Key ~= "" then
						FormatByKeyResult = Context.translator:FormatByKey(Key, ClientRunResult.args)
					elseif type(Key) == "table" and #Key > 0 then
						local List = {}
						
						for _, Value1 in Key do
							table.insert(List, Context.translator:FormatByKey(Value1, ClientRunResult.args))
						end
						FormatByKeyResult = table.concat(List, "\n")
					end
					if FormatByKeyResult then
						GetMessagesStoreModule(false).addSystemMessage(FormatByKeyResult, "RBXGlobal")
						
						if FFlagExpChatUseChannelTabsStore then
							GetChannelTabsStoreModule(false).markChannelUnread("RBXGlobal")
						end
					end
				end
				return true
			end
		end
	end
	return false
end