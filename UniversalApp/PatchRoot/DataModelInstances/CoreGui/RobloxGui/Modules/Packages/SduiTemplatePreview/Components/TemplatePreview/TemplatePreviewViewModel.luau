local _ = script:FindFirstAncestor("Components").Parent.Parent
local PreviewToolModule = require(script.Parent.Parent.Parent.PreviewTool)

return function(p1)
	-- upvalues: PreviewToolModule (copy)
	return PreviewToolModule(p1)
end