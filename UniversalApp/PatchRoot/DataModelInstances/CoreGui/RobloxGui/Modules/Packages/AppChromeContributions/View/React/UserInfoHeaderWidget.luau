local Parent = script:FindFirstAncestor("AppChromeContributions").Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local UseUserInfoHeaderWidgetViewModelModule = require(Parent.AppChromeContributions.Generated.View.React.useUserInfoHeaderWidgetViewModel)

return function(p1)
	-- upvalues: Parent (copy), UseUserInfoHeaderWidgetViewModelModule (copy), TypedReactModule (copy)
	local UserInfoHeaderWidgetModule = require(Parent.UserInfoHeaderWidget.Components.UserInfoHeaderWidget)
	local UseUserInfoHeaderWidgetViewModelModuleResult = UseUserInfoHeaderWidgetViewModelModule(p1.widgets.userInfo)
	
	return if UseUserInfoHeaderWidgetViewModelModuleResult == nil then nil else TypedReactModule.createElement(UserInfoHeaderWidgetModule.react(), { viewModel = UseUserInfoHeaderWidgetViewModelModuleResult })
end