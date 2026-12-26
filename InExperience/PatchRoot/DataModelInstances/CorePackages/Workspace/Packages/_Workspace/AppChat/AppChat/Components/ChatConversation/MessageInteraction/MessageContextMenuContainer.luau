-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local _ = require(AppChat.types)
local CryoModule = require(Parent.Cryo)
local ReactModule = require(Parent.React)
local MessageContextMenuModule = require(script.Parent.MessageContextMenu)
local UseLocalUserIdFunction = require(Parent.RobloxAppHooks).useLocalUserId
local UseGetConversationFromIdModule = require(AppChat.Hooks.useGetConversationFromId)
local Config = { messageId = "", conversationId = "", inputBoxRef = nil }

function MessageContextMenuContainer(p1)
	-- upvalues: CryoModule (copy), Config (copy), UseGetConversationFromIdModule (copy), UseLocalUserIdFunction (copy), ReactModule (copy), MessageContextMenuModule (copy)
	local UnionResult = CryoModule.Dictionary.union(Config, p1)
	local UseGetConversationFromIdModuleResult = UseGetConversationFromIdModule(UnionResult.conversationId)
	local GetResult = if UseGetConversationFromIdModuleResult and UseGetConversationFromIdModuleResult.messages then UseGetConversationFromIdModuleResult.messages:Get(UnionResult.messageId) else nil
	local UseLocalUserIdResult = UseLocalUserIdFunction()
	
	if GetResult then
		return ReactModule.createElement(MessageContextMenuModule, CryoModule.Dictionary.union(UnionResult, {
			message = GetResult,
			userOwnsMessage = GetResult.senderTargetId == UseLocalUserIdResult
		}))
	else
		return nil
	end
end

return ReactModule.memo(MessageContextMenuContainer)