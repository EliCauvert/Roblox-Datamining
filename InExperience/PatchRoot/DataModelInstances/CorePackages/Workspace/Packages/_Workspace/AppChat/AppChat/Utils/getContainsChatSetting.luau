-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

return function(List): boolean
	return if List then (table.find(List, "WhoCanChatWithMeInApp") or (table.find(List, "WhoCanGroupChatWithMeInApp") or (table.find(List, "WhoCanOneOnOnePartyWithMe") or table.find(List, "WhoCanGroupPartyWithMe")))) ~= nil else false
end