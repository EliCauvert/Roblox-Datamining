-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local PromiseModule = require(AppChat.Parent.Promise)
local GetConversationPageDataHydrationModule = require(AppChat.Stores.GetConversationPageDataHydration)

return function(p1)
	-- upvalues: GetConversationPageDataHydrationModule (copy), PromiseModule (copy)
	GetConversationPageDataHydrationModule.fetchPage(if p1 == nil then nil else p1.cursor)
	
	return PromiseModule.resolve(nil)
end