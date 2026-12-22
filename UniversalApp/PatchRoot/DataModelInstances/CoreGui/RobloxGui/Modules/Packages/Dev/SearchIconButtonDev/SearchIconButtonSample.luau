local Parent = script:FindFirstAncestor("SearchIconButtonDev").Parent.Parent

local function _()
	-- upvalues: Parent (copy)
	return require(Parent.SearchIconButton.Components.SearchIconButton.View.React.SearchIconButtonView)
end

local _ = function(_, p1)
	return p1
end

return function()
	-- upvalues: Parent (copy)
	local _ = require(Parent.SearchIconButton.Components.SearchIconButton.View.React.SearchIconButtonView)
	
	return {
		testId = "--search-icon-button",
		selectable = true,
		onActivated = function() end
	}
end