local Parent = script:FindFirstAncestor("SduiVerticalFeed").Parent
local _ = script:FindFirstAncestor("Components")
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ScrollDetectorModule = require(Parent.ScrollTelemetry.View.React.ScrollDetector)
local UseViewModelModule = require(Parent.PageRuntime.View.React.useViewModel)

return function(p1)
	-- upvalues: UseViewModelModule (copy), TypedReactModule (copy), ScrollDetectorModule (copy)
	local ViewModel = p1.viewModel
	local UseViewModelModuleResult = UseViewModelModule(ViewModel)
	
	return TypedReactModule.createElement(TypedReactModule.Fragment, nil, {
		ScrollDetector = if UseViewModelModuleResult(ViewModel.hasVideoScrollDetector) then TypedReactModule.createElement(ScrollDetectorModule, {
			scrollingFrameRef = UseViewModelModuleResult(ViewModel.scrollingFrameRef),
			onScrollStart = ViewModel.onVideoScrollStart,
			onScrollSettled = ViewModel.onVideoScrollSettled
		}) else nil
	})
end