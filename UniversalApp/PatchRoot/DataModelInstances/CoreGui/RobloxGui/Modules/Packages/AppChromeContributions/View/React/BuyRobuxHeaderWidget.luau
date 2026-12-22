local Parent = script:FindFirstAncestor("AppChromeContributions").Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local UseBuyRobuxHeaderWidgetViewModelModule = require(Parent.AppChromeContributions.Generated.View.React.useBuyRobuxHeaderWidgetViewModel)

return function(p1)
	-- upvalues: Parent (copy), UseBuyRobuxHeaderWidgetViewModelModule (copy), TypedReactModule (copy)
	local BuyRobuxHeaderWidgetModule = require(Parent.BuyRobuxHeaderWidget.Components.BuyRobuxHeaderWidget)
	local UseBuyRobuxHeaderWidgetViewModelModuleResult = UseBuyRobuxHeaderWidgetViewModelModule(p1.widgets.buyRobux)
	
	return if UseBuyRobuxHeaderWidgetViewModelModuleResult == nil then nil else TypedReactModule.createElement(BuyRobuxHeaderWidgetModule.react(), { viewModel = UseBuyRobuxHeaderWidgetViewModelModuleResult })
end