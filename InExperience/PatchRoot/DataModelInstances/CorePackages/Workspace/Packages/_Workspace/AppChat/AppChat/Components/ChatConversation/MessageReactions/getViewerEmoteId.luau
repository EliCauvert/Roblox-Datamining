local GetMessageReactionsViewModelStoreModule = require(script:FindFirstAncestor("AppChat").Stores.GetMessageReactionsViewModelStore)

return function(p1)
	-- upvalues: GetMessageReactionsViewModelStoreModule (copy)
	for _, value in GetMessageReactionsViewModelStoreModule(false).getDisplayReactions(p1)(false) do
		if value.has_user_reacted then
			return value.emote_id
		end
	end
	return nil
end