local _ = require(script:FindFirstAncestor("ExpChat").Stores.GetChatConfigurationStore.createChatConfigurationStore)

return function(p1): boolean
	return p1.Enabled == true and p1.ShowTypingIndicator ~= false
end