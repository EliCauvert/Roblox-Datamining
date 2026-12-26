-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local CommonMark = script:FindFirstAncestor("CommonMark")
local _ = require(CommonMark.node.Node)
local _ = require(CommonMark.renderer.NodeRenderer)
local Module = {}
Module.__index = Module

function Module:getNodeTypes()
	return {
		"TableBlock",
		"TableHead",
		"TableBody",
		"TableRow",
		"TableCell"
	}
end

function Module.render(p1, p2)
	local Kind = p2.kind
	
	if Kind == "TableBlock" then
		p1:renderBlock(p2)
		
		return
	end
	if Kind == "TableHead" then
		p1:renderHead(p2)
		
		return
	end
	if Kind == "TableBody" then
		p1:renderBody(p2)
		
		return
	end
	if Kind == "TableRow" then
		p1:renderRow(p2)
		
		return
	end
	if Kind == "TableCell" then
		p1:renderCell(p2)
	end
end

return Module