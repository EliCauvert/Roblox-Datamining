-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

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