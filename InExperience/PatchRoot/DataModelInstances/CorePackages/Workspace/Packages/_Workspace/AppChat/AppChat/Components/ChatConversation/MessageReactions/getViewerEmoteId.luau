-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local GetMessageReactionsViewModelStoreModule = require(script:FindFirstAncestor("AppChat").Stores.GetMessageReactionsViewModelStore)

return function(p1)
	-- upvalues: GetMessageReactionsViewModelStoreModule (copy)
	for _, Value in GetMessageReactionsViewModelStoreModule(false).getDisplayReactions(p1)(false) do
		if Value.has_user_reacted then
			return Value.emote_id
		end
	end
	return nil
end