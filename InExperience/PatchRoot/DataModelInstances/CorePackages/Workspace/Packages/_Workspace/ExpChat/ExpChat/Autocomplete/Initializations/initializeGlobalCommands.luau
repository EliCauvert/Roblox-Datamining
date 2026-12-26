-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local ExpChatSharedModule = require(script:FindFirstAncestor("ExpChat").Parent.ExpChatShared)

return function(p1)
	-- upvalues: ExpChatSharedModule (copy)
	for _, Value in ExpChatSharedModule.GlobalCommands.getGlobalEnabledCommands() do
		p1.trie:insert(Value.alias[1])
	end
	return p1.trie
end