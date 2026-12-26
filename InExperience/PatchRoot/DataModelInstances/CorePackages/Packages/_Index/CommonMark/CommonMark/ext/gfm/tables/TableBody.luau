-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local CustomNodeModule = require(script:FindFirstAncestor("CommonMark").node.CustomNode)

return function()
	-- upvalues: CustomNodeModule (copy)
	return CustomNodeModule.new("TableBody")
end