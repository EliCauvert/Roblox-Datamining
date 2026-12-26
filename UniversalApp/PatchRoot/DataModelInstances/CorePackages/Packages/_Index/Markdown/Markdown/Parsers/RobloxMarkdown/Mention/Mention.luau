-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local CommonMarkModule = require(script:FindFirstAncestor("Markdown").Parent.CommonMark)

return function(Id, Name)
	-- upvalues: CommonMarkModule (copy)
	local Mention = CommonMarkModule.Node.CustomNode.new("Mention")
	Mention.id = Id
	Mention.name = Name
	
	return Mention
end