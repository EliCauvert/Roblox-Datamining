-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local NodeModule = require(script:FindFirstAncestor("CommonMark").node.Node)

return function(Label, Destination, Title)
	-- upvalues: NodeModule (copy)
	local LinkReferenceDefinition = NodeModule.new("LinkReferenceDefinition", true)
	LinkReferenceDefinition.label = Label
	LinkReferenceDefinition.destination = Destination
	LinkReferenceDefinition.title = Title
	
	return LinkReferenceDefinition
end