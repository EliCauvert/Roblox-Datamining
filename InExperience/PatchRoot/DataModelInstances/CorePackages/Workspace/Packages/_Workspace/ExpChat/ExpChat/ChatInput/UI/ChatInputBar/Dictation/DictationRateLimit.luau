-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local GetDictationStateStoreModule = require(script:FindFirstAncestor("ExpChat").Stores.GetDictationStateStore)

return require(script.Parent.createDictationRateLimit)({
	getIsListening = function()
		-- upvalues: GetDictationStateStoreModule (copy)
		return GetDictationStateStoreModule(false).getIsListening(false)
	end
})