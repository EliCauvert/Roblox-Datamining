local CustomNodeModule = require(script:FindFirstAncestor("CommonMark").node.CustomNode)

return function()
	-- upvalues: CustomNodeModule (copy)
	return CustomNodeModule.new("TableBody")
end