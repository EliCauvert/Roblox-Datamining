local Parent = script.Parent.Parent.Parent.Parent.Parent.Parent
local SearchIconButtonModule = require(Parent.SearchIconButton.Components.SearchIconButton)
local TypedReactModule = require(Parent.TypedReact.TypedReact)

return function(p1)
	-- upvalues: TypedReactModule (copy), SearchIconButtonModule (copy)
	return TypedReactModule.createElement(SearchIconButtonModule.react(), {
		onActivated = p1.onActivated,
		testId = p1.testId or "--topbar-button-search"
	})
end