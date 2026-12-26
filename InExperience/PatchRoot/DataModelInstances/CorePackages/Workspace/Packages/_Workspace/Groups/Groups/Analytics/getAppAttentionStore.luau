-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local AppAttentionModule = require(script:FindFirstAncestor("Groups").Parent.AppAttention)
local AppAttentionStore = nil

return function()
	-- upvalues: AppAttentionStore (ref), AppAttentionModule (copy)
	if AppAttentionStore == nil then
		AppAttentionStore = AppAttentionModule.createAppAttentionStore()
	end
	return AppAttentionStore
end