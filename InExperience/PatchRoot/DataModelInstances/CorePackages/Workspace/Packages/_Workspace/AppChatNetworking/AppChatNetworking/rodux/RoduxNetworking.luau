-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local AppChatNetworking = script:FindFirstAncestor("AppChatNetworking")

return require(AppChatNetworking.Parent.RoduxNetworking).config({
	keyPath = "ChatAppReducer.networkStatus",
	killRequestWithFilteredIds = true,
	networkImpl = require(AppChatNetworking.url.HttpRequest).default
})