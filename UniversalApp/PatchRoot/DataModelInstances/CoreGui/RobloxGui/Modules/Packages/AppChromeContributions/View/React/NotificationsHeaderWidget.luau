local Parent = script:FindFirstAncestor("AppChromeContributions").Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local UseNotificationsHeaderWidgetViewModelModule = require(Parent.AppChromeContributions.Generated.View.React.useNotificationsHeaderWidgetViewModel)

return function(p1)
	-- upvalues: Parent (copy), UseNotificationsHeaderWidgetViewModelModule (copy), TypedReactModule (copy)
	local NotificationsHeaderWidgetModule = require(Parent.NotificationsHeaderWidget.Components.NotificationsHeaderWidget)
	local UseNotificationsHeaderWidgetViewModelModuleResult = UseNotificationsHeaderWidgetViewModelModule(p1.widgets.notifications)
	
	return if UseNotificationsHeaderWidgetViewModelModuleResult == nil then nil else TypedReactModule.createElement(NotificationsHeaderWidgetModule.react(), {
		viewModel = UseNotificationsHeaderWidgetViewModelModuleResult
	})
end