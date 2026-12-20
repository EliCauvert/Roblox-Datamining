local Parent = script:FindFirstAncestor("HeroUnitDev").Parent.Parent

local function _()
	-- upvalues: Parent (copy)
	return require(Parent.HeroUnit.Components.HeroUnit.View.React.HeroUnitView)
end

local _ = function(_, p1)
	return p1
end

return function()
	-- upvalues: Parent (copy)
	local _ = require(Parent.HeroUnit.Components.HeroUnit.View.React.HeroUnitView)
	
	return {}
end