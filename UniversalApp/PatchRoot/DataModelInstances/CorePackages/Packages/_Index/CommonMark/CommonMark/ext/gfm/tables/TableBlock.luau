local CustomBlockModule = require(script:FindFirstAncestor("CommonMark").node.CustomBlock)

return function()
	-- upvalues: CustomBlockModule (copy)
	return CustomBlockModule.new("TableBlock")
end