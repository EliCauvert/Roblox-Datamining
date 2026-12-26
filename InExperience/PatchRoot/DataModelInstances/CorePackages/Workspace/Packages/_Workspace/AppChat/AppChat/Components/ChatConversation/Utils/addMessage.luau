-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local ArgCheckModule = require(script:FindFirstAncestor("AppChat").Parent.ArgCheck)

return function(List, Content, p1)
	-- upvalues: ArgCheckModule (copy)
	ArgCheckModule.isType(List, "table", "addMessage.messages")
	ArgCheckModule.isType(Content, "string", "addMessage.value")
	
	if Content == "" then
		return List
	else
		table.insert(List, p1 and { placeId = Content } or { content = Content })
		
		return List
	end
end