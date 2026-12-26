-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local HttpRequestModule = require(script.Parent.Parent.HttpRequest)

return {
	networkImpl = HttpRequestModule.config({
		requestFunction = HttpRequestModule.requestFunctions.HttpRbxApi,
		maxRetryCount = game:DefineFastInt("GameInviteHttpRetryCount", 0)
	})
}