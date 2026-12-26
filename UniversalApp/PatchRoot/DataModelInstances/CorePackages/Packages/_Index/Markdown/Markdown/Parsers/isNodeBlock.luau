-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Markdown = script:FindFirstAncestor("Markdown")
local NodeTypeModule = require(Markdown.Enums.NodeType)
local _ = require(Markdown.Types)

return function(p1): boolean
	-- upvalues: NodeTypeModule (copy)
	return p1.name ~= "TAG" and (p1.type == NodeTypeModule.Block or p1.type == NodeTypeModule.TextBlock)
end