local _ = script:FindFirstAncestor("SduiRenderer").Parent
local NodeFunction = require(script.Parent.createSduiNode).node

return function(p1, p2)
	-- upvalues: NodeFunction (copy)
	local EstimatedListHeight = if p1 == nil then nil else p1.estimatedListHeight
	
	return if p1 == nil or EstimatedListHeight == nil or next(NodeFunction(p1).slots(p2)) ~= nil then nil else EstimatedListHeight(p2)
end