local Parent = script:FindFirstAncestor("Components").Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local SduiNodeModule = require(Parent.SduiRenderer.View.React.SduiNode)
local ReactResult = require(Parent.Tile.Components.Tile).react()
local ReactResult1 = require(Parent.Tile.Components.TileFooter).react()
local UseViewModelModule = require(Parent.PageRuntime.View.React.useViewModel)

local function _(Node)
	-- upvalues: TypedReactModule (copy), SduiNodeModule (copy)
	return if Node then TypedReactModule.createElement(SduiNodeModule, { node = Node }) else nil
end

return TypedReactModule.memo(function(p1)
	-- upvalues: UseViewModelModule (copy), TypedReactModule (copy), ReactResult1 (copy), ReactResult (copy), SduiNodeModule (copy)
	local ViewModel = p1.viewModel
	local UseViewModelModuleResult = UseViewModelModule(ViewModel)
	local UseViewModelModuleResultResult = UseViewModelModuleResult(ViewModel.tileNodes)
	local CreateElementFunction = TypedReactModule.createElement
	local BackgroundImageComponent = UseViewModelModuleResultResult.backgroundImageComponent
	local Element = if BackgroundImageComponent then TypedReactModule.createElement(SduiNodeModule, { node = BackgroundImageComponent }) else nil
	local BottomButtonComponent = UseViewModelModuleResultResult.bottomButtonComponent
	local Element1 = if BottomButtonComponent then TypedReactModule.createElement(SduiNodeModule, { node = BottomButtonComponent }) else nil
	local CtaButtonComponent = UseViewModelModuleResultResult.ctaButtonComponent
	local Element2 = if CtaButtonComponent then TypedReactModule.createElement(SduiNodeModule, { node = CtaButtonComponent }) else nil
	local FocusNavigationActionsComponent = UseViewModelModuleResultResult.focusNavigationActionsComponent
	local config = {
		tile = UseViewModelModuleResult(ViewModel.tile),
		backgroundImageComponent = Element,
		bottomButtonComponent = Element1,
		ctaButtonComponent = Element2,
		focusNavigationActionsComponent = if FocusNavigationActionsComponent then TypedReactModule.createElement(SduiNodeModule, { node = FocusNavigationActionsComponent }) else nil
	}
	local Element3 = if UseViewModelModuleResult(ViewModel.shouldShowDefaultFooter) then TypedReactModule.createElement(ReactResult1, {
		testId = "--sdui-song-tile-footer-artist",
		leftText = UseViewModelModuleResult(ViewModel.artistText)
	}) else nil
	
	if not Element3 then
		local FooterComponent = UseViewModelModuleResultResult.footerComponent
		Element3 = if FooterComponent then TypedReactModule.createElement(SduiNodeModule, { node = FooterComponent }) else nil
	end
	config.footerComponent = Element3
	local ImageComponent = UseViewModelModuleResultResult.imageComponent
	config.imageComponent = if ImageComponent then TypedReactModule.createElement(SduiNodeModule, { node = ImageComponent }) else nil
	local ThumbnailOverlayComponent = UseViewModelModuleResultResult.thumbnailOverlayComponent
	config.thumbnailOverlayComponent = if ThumbnailOverlayComponent then TypedReactModule.createElement(SduiNodeModule, { node = ThumbnailOverlayComponent }) else nil
	local TitleComponent = UseViewModelModuleResultResult.titleComponent
	config.titleComponent = if TitleComponent then TypedReactModule.createElement(SduiNodeModule, { node = TitleComponent }) else nil
	
	return CreateElementFunction(ReactResult, config)
end)