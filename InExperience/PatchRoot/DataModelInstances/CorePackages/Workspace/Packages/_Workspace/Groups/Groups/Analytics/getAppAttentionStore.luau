local AppAttentionModule = require(script:FindFirstAncestor("Groups").Parent.AppAttention)
local AppAttentionStore = nil

return function()
	-- upvalues: AppAttentionStore (ref), AppAttentionModule (copy)
	if AppAttentionStore == nil then
		AppAttentionStore = AppAttentionModule.createAppAttentionStore()
	end
	return AppAttentionStore
end