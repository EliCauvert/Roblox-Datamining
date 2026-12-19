local Parent = script:FindFirstAncestor("SduiSharedContentDev").Parent.Parent

local function _()
	-- upvalues: Parent (copy)
	return require(Parent.SduiSharedContent.Components.ContentRow.View.React.ContentRowView)
end

local _ = function(_, p1)
	return p1
end

return function()
	-- upvalues: Parent (copy)
	local _ = require(Parent.SduiSharedContent.Components.ContentRow.View.React.ContentRowView)
	
	return {}
end