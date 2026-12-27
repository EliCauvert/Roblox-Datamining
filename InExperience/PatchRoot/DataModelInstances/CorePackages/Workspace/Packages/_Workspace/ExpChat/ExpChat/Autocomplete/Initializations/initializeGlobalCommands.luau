local ExpChatSharedModule = require(script:FindFirstAncestor("ExpChat").Parent.ExpChatShared)

return function(p1)
	-- upvalues: ExpChatSharedModule (copy)
	for _, value in ExpChatSharedModule.GlobalCommands.getGlobalEnabledCommands() do
		p1.trie:insert(value.alias[1])
	end
	return p1.trie
end