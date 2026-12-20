local Parent = script:FindFirstAncestor("SectionHeaderDev").Parent.Parent

local function _()
	-- upvalues: Parent (copy)
	return require(Parent.SectionHeader.Components.InfoIcon.View.React.InfoIconView)
end

local _ = function(_, p1)
	return p1
end

return function()
	-- upvalues: Parent (copy)
	local _ = require(Parent.SectionHeader.Components.InfoIcon.View.React.InfoIconView)
	
	return {
		onActivated = function(_) end,
		onAnchorRef = function(_) end
	}
end