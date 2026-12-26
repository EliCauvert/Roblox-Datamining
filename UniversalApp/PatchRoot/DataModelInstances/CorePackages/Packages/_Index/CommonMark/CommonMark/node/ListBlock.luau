-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local NodeModule = require(script:FindFirstAncestor("CommonMark").node.Node)

return {
	new = function(p1)
		-- upvalues: NodeModule (copy)
		local NewNode = NodeModule.new(p1, true)
		NewNode.tight = false
		
		return NewNode
	end
}