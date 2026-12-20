local CustomNodeModule = require(script:FindFirstAncestor("CommonMark").node.CustomNode)

return {
	Alignment = table.freeze({ LEFT = "LEFT", CENTER = "CENTER", RIGHT = "RIGHT" }),
	new = function()
		-- upvalues: CustomNodeModule (copy)
		local TableCell = CustomNodeModule.new("TableCell")
		TableCell.header = false
		TableCell.alignment = nil
		TableCell.width = 0
		
		return TableCell
	end
}