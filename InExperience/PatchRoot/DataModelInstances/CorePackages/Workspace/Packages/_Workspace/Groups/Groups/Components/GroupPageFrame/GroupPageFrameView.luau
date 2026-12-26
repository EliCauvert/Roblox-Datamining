-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.3ms ]]

local Groups = script:FindFirstAncestor("Groups")
local Parent = Groups.Parent
local AppPage = require(Parent.RobloxAppEnums).AppPage
local UseCloseWithBackButtonFunction = require(Parent.AppBlox).useCloseWithBackButton
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local SduiSharedUtilitiesModule = require(Parent.SduiSharedUtilities)
local ConstantsModule = require(Groups.Common.constants)
local GroupHeaderSkeletonModule = require(script.Parent.GroupHeaderSkeleton)
local IconName = FoundationModule.Enums.IconName

return ReactModule.memo(function(p1)
	-- upvalues: ReactModule (copy), UseCloseWithBackButtonFunction (copy), FoundationModule (copy), IconName (copy), SduiSharedUtilitiesModule (copy), AppPage (copy), GroupHeaderSkeletonModule (copy), ConstantsModule (copy)
	local OnCloseActivatedFunction = p1.onCloseActivated
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: OnCloseActivatedFunction (copy)
		if OnCloseActivatedFunction then
			OnCloseActivatedFunction()
		end
	end, { OnCloseActivatedFunction })
	local UseCloseWithBackButtonResult = UseCloseWithBackButtonFunction(nil, if p1.includeNavigationHeaderBar then UseResult else nil)
	local UseTokensResult = FoundationModule.Hooks.useTokens()
	local Element = if p1.showsBackButton then ReactModule.createElement(FoundationModule.View, {
		tag = "row align-y-center size-full-1400 padding-x-medium",
		ZIndex = 2,
		testId = "GroupPageFrame.BackRow",
		Position = UDim2.fromOffset(0, p1.statusBarHeight)
	}, {
		Button = ReactModule.createElement(FoundationModule.View, {
			tag = "row align-x-center align-y-center size-1000-1000 radius-circle",
			testId = "GroupPageFrame.Back",
			backgroundStyle = UseTokensResult.Color.Extended.Black.Black_30,
			stateLayer = { mode = FoundationModule.Enums.StateLayerMode.Dark },
			cursor = {
				radius = UDim.new(0, UseTokensResult.Radius.Circle),
				offset = UseTokensResult.Size.Size_150,
				borderWidth = UseTokensResult.Stroke.Thicker
			},
			onActivated = UseResult
		}, {
			Icon = ReactModule.createElement(FoundationModule.Icon, {
				name = IconName.ChevronLargeLeft,
				size = FoundationModule.Enums.IconSize.Large,
				style = UseTokensResult.Color.Extended.White.White_100
			})
		})
	}) else nil
	
	return ReactModule.createElement(FoundationModule.View, {
		testId = "GroupPageFrame",
		tag = "bg-surface-0",
		Position = UDim2.fromOffset(0, -p1.screenTopOffset),
		Size = UDim2.new(1, 0, 1, p1.screenTopOffset),
		ref = UseCloseWithBackButtonResult
	}, {
		Scroll = ReactModule.createElement(FoundationModule.ScrollView, {
			tag = "size-full",
			testId = "GroupPageFrame.Scroll",
			scrollingFrameRef = p1.scrollingFrameRef,
			layout = {
				FillDirection = Enum.FillDirection.Vertical,
				HorizontalAlignment = Enum.HorizontalAlignment.Center,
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
			TopOverlay = if p1.topOverlayHeight > 0 then ReactModule.createElement(FoundationModule.View, {
				LayoutOrder = 0,
				testId = "GroupPageFrame.TopOverlay",
				Size = UDim2.new(1, 0, 0, p1.topOverlayHeight)
			}) else nil,
			Header = if p1.headerConfigKey then ReactModule.createElement(SduiSharedUtilitiesModule.SduiFeatureEntryPoint, {
				shouldDisplayError = false,
				LayoutOrder = 1,
				appPage = AppPage.Groups,
				configKey = p1.headerConfigKey,
				identifier = p1.headerIdentifier,
				loadTimer = p1.headerLoadTimer,
				loadingSlot = ReactModule.createElement(GroupHeaderSkeletonModule, { isBelowBack = p1.topOverlayHeight > 0 })
			}) else nil,
			Content = ReactModule.createElement(FoundationModule.View, {
				LayoutOrder = 2,
				tag = "size-full-0 auto-y",
				testId = "GroupPageFrame.Content",
				padding = Vector2.new(UseTokensResult.Size.Size_800, 0),
				sizeConstraint = {
					MaxSize = Vector2.new(ConstantsModule.COMMUNITY_CONTENT_MAX_WIDTH + 2 * UseTokensResult.Size.Size_800, math.huge)
				}
			}, {
				Clip = ReactModule.createElement(FoundationModule.View, {
					tag = "size-full-0 auto-y clip",
					testId = "GroupPageFrame.Content.Clip"
				}, p1.children)
			})
		}),
		Back = Element,
		Snackbar = if p1.snackbar then ReactModule.createElement(FoundationModule.View, {
			tag = "anchor-top-center auto-xy padding-top-large",
			ZIndex = 3,
			testId = "GroupPageFrame.Snackbar",
			Position = UDim2.new(0.5, 0, 0, p1.topOverlayHeight)
		}, {
			Snackbar = ReactModule.createElement(FoundationModule.Snackbar_DEPRECATED, {
				title = p1.snackbar.title,
				icon = p1.snackbar.icon,
				onClose = p1.onSnackbarDismissed
			})
		}) else nil
	})
end)