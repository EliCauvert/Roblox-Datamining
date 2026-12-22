local Parent = script:FindFirstAncestor("Components").Parent.Parent
local _ = script:FindFirstAncestor("Components")
local FoundationModule = require(Parent.Foundation)
local HeaderBarIconButtonViewModule = require(Parent.HeaderBarIconButton.Components.HeaderBarIconButton.View.React.HeaderBarIconButtonView)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local UseBoundModule = require(Parent.PageRuntime.View.React.useBound)

return function(p1)
	-- upvalues: UseBoundModule (copy), TypedReactModule (copy), HeaderBarIconButtonViewModule (copy), FoundationModule (copy)
	local UseBoundModuleResult = UseBoundModule(p1.viewModel.showBadge)
	local UseRefResult = TypedReactModule.useRef(nil)
	local Current = UseRefResult.current
	
	if Current == nil or Current.visible ~= UseBoundModuleResult then
		Current = { kind = "dot", visible = UseBoundModuleResult }
		UseRefResult.current = Current
	end
	return TypedReactModule.createElement(HeaderBarIconButtonViewModule, {
		testId = "--topbar-button-robux",
		badge = Current,
		icon = FoundationModule.Enums.IconName.Robux,
		onActivated = p1.viewModel.onActivated
	})
end