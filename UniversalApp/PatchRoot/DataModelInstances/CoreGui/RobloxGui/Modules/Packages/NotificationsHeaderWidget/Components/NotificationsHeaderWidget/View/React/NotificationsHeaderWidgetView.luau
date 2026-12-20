local Parent = script:FindFirstAncestor("Components").Parent.Parent
local _ = script:FindFirstAncestor("Components")
local FoundationModule = require(Parent.Foundation)
local HeaderBarIconButtonViewModule = require(Parent.HeaderBarIconButton.Components.HeaderBarIconButton.View.React.HeaderBarIconButtonView)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local UseBoundModule = require(Parent.PageRuntime.View.React.useBound)

return function(p1)
	-- upvalues: UseBoundModule (copy), TypedReactModule (copy), HeaderBarIconButtonViewModule (copy), FoundationModule (copy)
	local UseBoundModuleResult = UseBoundModule(p1.viewModel.badge)
	local UseRefResult = TypedReactModule.useRef(nil)
	local Current = UseRefResult.current
	
	if Current == nil or Current.kind ~= "count" or Current.count ~= UseBoundModuleResult then
		Current = { kind = "count", count = UseBoundModuleResult }
		UseRefResult.current = Current
	end
	return TypedReactModule.createElement(HeaderBarIconButtonViewModule, {
		badge = Current,
		icon = FoundationModule.Enums.IconName.Bell,
		onActivated = p1.viewModel.onActivated
	})
end