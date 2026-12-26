-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local NodeModule = require(script:FindFirstAncestor("CommonMark").node.Node)

return function()
	-- upvalues: NodeModule (copy)
	local ListItem = NodeModule.new("ListItem", true)
	ListItem.markerIndent = nil
	ListItem.contentIndent = nil
	
	return ListItem
end