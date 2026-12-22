local Components = script:FindFirstAncestor("Components")
local Parent = Components.Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactResult = require(Components.Tile).react()
local UseViewModelModule = require(Parent.PageRuntime.View.React.useViewModel)

return function(p1)
	-- upvalues: UseViewModelModule (copy), TypedReactModule (copy), ReactResult (copy)
	local ViewModel = p1.viewModel
	
	return TypedReactModule.createElement(ReactResult, {
		tile = UseViewModelModule(ViewModel)(ViewModel.tile),
		backgroundImageComponent = p1.backgroundImageComponent,
		bottomButtonComponent = p1.bottomButtonComponent,
		ctaButtonComponent = p1.ctaButtonComponent,
		footerComponent = p1.footerComponent,
		imageComponent = p1.imageComponent,
		focusNavigationActionsComponent = p1.focusNavigationActionsComponent,
		thumbnailOverlayComponent = p1.thumbnailOverlayComponent,
		thumbnailOverflowMenuComponent = p1.thumbnailOverflowMenuComponent,
		titleComponent = p1.titleComponent,
		renderHoverState = p1.renderHoverState,
		children = p1.children
	})
end