-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

return {
	seedConversationStore = function(p1, p2, p3)
		p1.clear()
		
		for _, Value in pairs(p2 or {}) do
			p1.upsertConversation(Value)
		end
		if p3 ~= nil then
			p1.setListStatus(p3)
		end
	end
}