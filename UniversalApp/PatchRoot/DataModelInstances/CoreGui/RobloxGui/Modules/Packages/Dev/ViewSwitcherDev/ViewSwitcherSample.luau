local Parent = script:FindFirstAncestor("ViewSwitcherDev").Parent.Parent
local _ = Parent.ViewSwitcher.Components.ViewSwitcher
local ConstantGetterModule = require(Parent.Dev.PageRuntimeDev.constantGetter)

return function()
	-- upvalues: ConstantGetterModule (copy)
	return {
		tabs = ConstantGetterModule({
			{ id = "home", text = "Home" },
			{ id = "following", text = "Following" },
			{ id = "recommended", text = "Recommended" }
		}),
		activeId = ConstantGetterModule("home"),
		fillBehavior = ConstantGetterModule("Fill"),
		onActivated = function() end
	}
end