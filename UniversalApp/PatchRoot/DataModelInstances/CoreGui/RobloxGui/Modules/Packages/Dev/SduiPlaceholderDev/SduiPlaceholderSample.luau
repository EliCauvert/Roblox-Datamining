local Parent = script:FindFirstAncestor("SduiPlaceholderDev").Parent.Parent

local function _()
	-- upvalues: Parent (copy)
	return require(Parent.SduiPlaceholder.Components.SduiPlaceholder.View.React.SduiPlaceholderView)
end

local _ = function(_, p1)
	return p1
end

return function()
	-- upvalues: Parent (copy)
	local _ = require(Parent.SduiPlaceholder.Components.SduiPlaceholder.View.React.SduiPlaceholderView)
	
	return {}
end