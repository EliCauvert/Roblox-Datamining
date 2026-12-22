local _ = script:FindFirstAncestor("SduiTemplatePreview").Parent
local PreviewToolModule = require(script.Parent.PreviewTool)

return function(p1)
	-- upvalues: PreviewToolModule (copy)
	return PreviewToolModule(p1)
end