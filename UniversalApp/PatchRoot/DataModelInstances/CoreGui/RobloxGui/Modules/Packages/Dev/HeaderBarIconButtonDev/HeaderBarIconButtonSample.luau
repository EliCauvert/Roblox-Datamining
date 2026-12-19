local Parent = script:FindFirstAncestor("HeaderBarIconButtonDev").Parent.Parent

local function _()
	-- upvalues: Parent (copy)
	return require(Parent.HeaderBarIconButton.Components.HeaderBarIconButton.View.React.HeaderBarIconButtonView)
end

local _ = function(_, p1)
	return p1
end

return function()
	-- upvalues: Parent (copy)
	local _ = require(Parent.HeaderBarIconButton.Components.HeaderBarIconButton.View.React.HeaderBarIconButtonView)
	
	return {
		icon = "bell",
		onActivated = function() end
	}
end