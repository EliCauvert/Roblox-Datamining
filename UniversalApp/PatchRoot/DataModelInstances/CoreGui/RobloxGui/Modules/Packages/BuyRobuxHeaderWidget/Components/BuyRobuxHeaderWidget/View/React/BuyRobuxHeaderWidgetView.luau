local Parent = script:FindFirstAncestor("Components").Parent.Parent
local _ = script:FindFirstAncestor("Components")
local FoundationModule = require(Parent.Foundation)
local HeaderBarIconButtonViewModule = require(Parent.HeaderBarIconButton.Components.HeaderBarIconButton.View.React.HeaderBarIconButtonView)
local TypedReactModule = require(Parent.TypedReact.TypedReact)

return function(p1)
	-- upvalues: TypedReactModule (copy), HeaderBarIconButtonViewModule (copy), FoundationModule (copy)
	return TypedReactModule.createElement(HeaderBarIconButtonViewModule, {
		testId = "--topbar-button-robux",
		icon = FoundationModule.Enums.IconName.Robux,
		onActivated = p1.viewModel.onActivated
	})
end