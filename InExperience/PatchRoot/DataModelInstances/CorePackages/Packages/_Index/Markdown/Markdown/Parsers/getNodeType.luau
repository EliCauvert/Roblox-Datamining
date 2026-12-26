-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Markdown = script:FindFirstAncestor("Markdown")
local _ = require(Markdown.Types)
local NodeTypeModule = require(Markdown.Enums.NodeType)

return function(p1, p2)
	-- upvalues: NodeTypeModule (copy)
	local NodeSetting = p2.nodeConfiguration[p1]
	
	if NodeSetting then
		return NodeSetting.type
	else
		warn(`No node configuration found for {p1}`)
		
		return NodeTypeModule.Block
	end
end