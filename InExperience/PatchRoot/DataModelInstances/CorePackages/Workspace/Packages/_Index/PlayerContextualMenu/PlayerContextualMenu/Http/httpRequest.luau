-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local HttpRequestModule = require(script:FindFirstAncestor("PlayerContextualMenu").Parent.HttpRequest)

return HttpRequestModule.config({
	maxRetryCount = 0,
	requestFunction = HttpRequestModule.requestFunctions.HttpRbxApi
})