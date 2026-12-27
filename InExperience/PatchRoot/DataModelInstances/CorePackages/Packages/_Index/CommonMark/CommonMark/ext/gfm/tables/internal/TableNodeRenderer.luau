local CommonMark = script:FindFirstAncestor("CommonMark")
local _ = require(CommonMark.node.Node)
local _ = require(CommonMark.renderer.NodeRenderer)
local TableNodeRendererModule = {}
TableNodeRendererModule.__index = TableNodeRendererModule

function TableNodeRendererModule:getNodeTypes()
	return {
		"TableBlock",
		"TableHead",
		"TableBody",
		"TableRow",
		"TableCell"
	}
end

function TableNodeRendererModule.render(p1, p2)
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

return TableNodeRendererModule