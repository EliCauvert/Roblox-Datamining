local Parent = script.Parent.Parent.Parent.Parent.Parent.Parent
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)

return function(p1)
	-- upvalues: TypedReactModule (copy), FoundationModule (copy)
	return TypedReactModule.createElement(FoundationModule.IconButton, {
		isCircular = true,
		icon = FoundationModule.Enums.IconName.MagnifyingGlass,
		onActivated = p1.onActivated,
		testId = p1.testId or "--topbar-button-search"
	})
end