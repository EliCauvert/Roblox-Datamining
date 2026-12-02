local Parent = script:FindFirstAncestor("Groups").Parent
local AppPage = require(Parent.RobloxAppEnums).AppPage
local UseCloseWithBackButtonFunction = require(Parent.AppBlox).useCloseWithBackButton
local CompositionTags = require(Parent.AppComposition).CompositionTags
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local SduiSharedUtilitiesModule = require(Parent.SduiSharedUtilities)
local GroupHeaderSkeletonModule = require(script.Parent.GroupHeaderSkeleton)

return ReactModule.memo(function(p1)
	-- upvalues: ReactModule (copy), UseCloseWithBackButtonFunction (copy), FoundationModule (copy), SduiSharedUtilitiesModule (copy), CompositionTags (copy), AppPage (copy), GroupHeaderSkeletonModule (copy)
	local OnCloseActivatedFunction = p1.onCloseActivated
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: OnCloseActivatedFunction (copy)
		if OnCloseActivatedFunction then
			OnCloseActivatedFunction()
		end
	end, { OnCloseActivatedFunction })
	
	return ReactModule.createElement(FoundationModule.View, {
		testId = "GroupPageFrame",
		tag = "col size-full bg-surface-0",
		ref = UseCloseWithBackButtonFunction(nil, if p1.includeNavigationHeaderBar then UseResult else nil)
	}, {
		NavigationHeader = if p1.includeNavigationHeaderBar then ReactModule.createElement(SduiSharedUtilitiesModule.SduiPageNavigationHeader, {
			layoutOrder = 1,
			navButtonType = "back",
			title = p1.title,
			contentTag = CompositionTags.ContentRegion.Header,
			closeCallback = UseResult
		}) else nil,
		Body = ReactModule.createElement(FoundationModule.View, { LayoutOrder = 2, tag = "fill size-full-0" }, {
			Scroll = ReactModule.createElement(FoundationModule.ScrollView, {
				tag = "size-full",
				testId = "GroupPageFrame.Scroll",
				scrollingFrameRef = p1.scrollingFrameRef,
				layout = {
					FillDirection = Enum.FillDirection.Vertical,
					SortOrder = Enum.SortOrder.LayoutOrder
				},
				scroll = {
					AutomaticCanvasSize = Enum.AutomaticSize.Y,
					CanvasSize = UDim2.new(1, 0, 0, 0),
					ScrollingDirection = Enum.ScrollingDirection.Y,
					ScrollingEnabled = p1.scrollingEnabled,
					scrollBarVisibility = FoundationModule.Enums.Visibility.Auto
				}
			}, {
				Header = if p1.headerConfigKey then ReactModule.createElement(SduiSharedUtilitiesModule.SduiFeatureEntryPoint, {
					shouldDisplayError = false,
					LayoutOrder = 1,
					appPage = AppPage.Groups,
					configKey = p1.headerConfigKey,
					loadTimer = p1.headerLoadTimer,
					loadingSlot = ReactModule.createElement(GroupHeaderSkeletonModule)
				}) else nil,
				Content = ReactModule.createElement(FoundationModule.View, {
					LayoutOrder = 2,
					tag = "size-full-0 auto-y",
					testId = "GroupPageFrame.Content",
					padding = Vector2.new(FoundationModule.Hooks.useTokens().Size.Size_800, 0)
				}, p1.children)
			}),
			Snackbar = if p1.snackbar then ReactModule.createElement(FoundationModule.View, {
				tag = "position-top-center anchor-top-center auto-xy padding-top-large",
				ZIndex = 2,
				testId = "GroupPageFrame.Snackbar"
			}, {
				Snackbar = ReactModule.createElement(FoundationModule.Snackbar_DEPRECATED, {
					title = p1.snackbar.title,
					icon = p1.snackbar.icon,
					onClose = p1.onSnackbarDismissed
				})
			}) else nil
		})
	})
end)