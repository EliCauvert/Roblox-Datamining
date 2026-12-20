local Parent = script:FindFirstAncestor("CollectionViewsDev").Parent.Parent

local function _()
	return require(script.Parent.View.React.RevealRowsCta)
end

local _ = function()
	-- upvalues: Parent (copy)
	return require(Parent.CollectionViews.Components.RevealRowsButtonWithDivider.View.React.RevealRowsButtonWithDividerView)
end

local _ = function(_, p1)
	return p1
end

return function()
	-- upvalues: Parent (copy)
	local _ = require(Parent.CollectionViews.Components.RevealRowsButtonWithDivider.View.React.RevealRowsButtonWithDividerView)
	
	return {
		layoutOrder = 1,
		zIndex = 1,
		ctaComponent = require(script.Parent.View.React.RevealRowsCta)()
	}
end