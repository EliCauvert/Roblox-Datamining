local Parent = script:FindFirstAncestor("FlyoutSidePanel").Parent
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local UseTextModule = require(Parent.Localization.View.React.useText)
local UseViewModelModule = require(Parent.PageRuntime.View.React.useViewModel)

return function(p1)
	-- upvalues: UseViewModelModule (copy), UseTextModule (copy), TypedReactModule (copy), FoundationModule (copy)
	local ViewModel = p1.viewModel
	local UseViewModelModuleResult = UseViewModelModule(ViewModel)
	local LuaAppsNextDebugSettingsTitle = UseTextModule("LuaAppsNext.DebugSettings.Title")
	
	return TypedReactModule.createElement(FoundationModule.View, {
		tag = "col size-full-0 auto-y data-testid=FlyoutSidePanelView"
	}, {
		Debug = if UseViewModelModuleResult(ViewModel.isDebugShown) then TypedReactModule.createElement(FoundationModule.View, {
			tag = "row auto-y size-full-1000 align-y-center padding-x-xlarge",
			testId = "Debug",
			onActivated = ViewModel.onDebugActivated
		}, {
			Label = TypedReactModule.createElement(FoundationModule.Text, {
				tag = "fill auto-y text-label-medium text-wrap content-default",
				Text = LuaAppsNextDebugSettingsTitle
			})
		}) else nil
	})
end