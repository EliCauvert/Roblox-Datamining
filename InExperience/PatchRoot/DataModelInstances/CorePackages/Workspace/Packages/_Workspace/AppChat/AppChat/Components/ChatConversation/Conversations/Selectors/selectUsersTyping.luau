-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local GetDeepValueModule = require(script:FindFirstAncestor("AppChat").Utils.getDeepValue)

return function(p1, p2)
	-- upvalues: GetDeepValueModule (copy)
	local DeepValueModule = GetDeepValueModule(p1, string.format("ChatAppReducer.Conversations.%s", p2 or ""))
	
	if not DeepValueModule or not DeepValueModule.usersTyping or not p1.Users then
		return {}
	end
	local UsersTyping = DeepValueModule.usersTyping
	local Users = p1.Users
	local List = {}
	
	for i, Value in pairs(UsersTyping) do
		if i ~= p1.LocalUserId and Value then
			table.insert(List, Users[i])
		end
	end
	return List
end