local Parent = script:FindFirstAncestor("AppChromeContributions").Parent
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)

return function(p1)
	-- upvalues: Parent (copy), TypedReactModule (copy), FoundationModule (copy)
	return TypedReactModule.createElement(require(Parent.HeaderBarIconButton.Components.HeaderBarIconButton.View.React.HeaderBarIconButtonView), {
		testId = "--topbar-button-robux",
		badge = nil,
		icon = FoundationModule.Enums.IconName.Robux,
		onActivated = p1.widgets.buyRobux.onActivated
	})
end