-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.9ms ]]

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local AppCompositionModule = require(Parent.AppComposition)
local FoundationModule = require(Parent.Foundation)
local MomentsCommonModule = require(Parent.MomentsCommon)
local ReactModule = require(Parent.React)
local Skeleton = FoundationModule.Skeleton
local View = FoundationModule.View
local Radius = FoundationModule.Enums.Radius
local UseCompositionLayoutFunction = AppCompositionModule.useCompositionLayout
local UseDeviceInsetsFunction = MomentsCommonModule.Hooks.useDeviceInsets
local UseFormFactorFunction = MomentsCommonModule.Hooks.useFormFactor
local UseTokensFunction = FoundationModule.Hooks.useTokens
local FormFactor = MomentsCommonModule.Enums.FormFactor
local GradientBackdrop = MomentsCommonModule.Components.GradientBackdrop
local MomentLayoutModule = require(script.Parent.momentLayout)
local MomentOverlayInsetContextModule = require(script.Parent.MomentOverlayInsetContext)
local MomentPushedFeedSafeAreaContextModule = require(script.Parent.MomentPushedFeedSafeAreaContext)
local FFlagMomentsFeedAboveNavBarModule = require(Moments.Flags.FFlagMomentsFeedAboveNavBar)
local FFlagMomentsHideNavBarOnScrollModule = require(Moments.Flags.FFlagMomentsHideNavBarOnScroll)

return function(p1)
	-- upvalues: UseTokensFunction (copy), UseFormFactorFunction (copy), UseCompositionLayoutFunction (copy), UseDeviceInsetsFunction (copy), FormFactor (copy), ReactModule (copy), MomentPushedFeedSafeAreaContextModule (copy), MomentOverlayInsetContextModule (copy), FFlagMomentsHideNavBarOnScrollModule (copy), FFlagMomentsFeedAboveNavBarModule (copy), View (copy), Skeleton (copy), Radius (copy), MomentLayoutModule (copy), GradientBackdrop (copy)
	local UseTokensResult = UseTokensFunction()
	local UseFormFactorResult = UseFormFactorFunction()
	local UseCompositionLayoutResult = UseCompositionLayoutFunction()
	local UseDeviceInsetsResult = UseDeviceInsetsFunction()
	local IsUseFormFactorResultMatch = UseFormFactorResult == FormFactor.Wide
	local Margin: number = UseCompositionLayoutResult.margin
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(UDim2.fromScale(1, 0))
	local ScaledXLarge = 2 * UseTokensResult.Padding.XLarge
	local UseResult = ReactModule.useCallback(function(Frame)
		-- upvalues: UseBindingResult2 (copy), ScaledXLarge (copy)
		UseBindingResult2(UDim2.new(1, 0, 0, Frame.AbsoluteSize.Y + ScaledXLarge))
	end, { ScaledXLarge })
	local UseMomentPushedFeedSafeAreaResult = MomentPushedFeedSafeAreaContextModule.useMomentPushedFeedSafeArea()
	local UseDeviceInsetsResult1 = if UseMomentPushedFeedSafeAreaResult == nil then UseDeviceInsetsResult else UseMomentPushedFeedSafeAreaResult
	local UseMomentOverlayInsetResult: number = MomentOverlayInsetContextModule.useMomentOverlayInset()
	local UseMomentOverlayInsetRatioResult = if FFlagMomentsHideNavBarOnScrollModule then MomentOverlayInsetContextModule.useMomentOverlayInsetRatio() else nil
	local UseMomentOverlayInsetResult1: number = UseMomentOverlayInsetResult
	local IsUseMomentOverlayInsetResultAbove = UseMomentOverlayInsetResult1 > 0
	
	if FFlagMomentsFeedAboveNavBarModule then
		UseMomentOverlayInsetResult1 = 0
		IsUseMomentOverlayInsetResultAbove = UseMomentOverlayInsetResult > 0
	end
	local Largest = math.max(UseTokensResult.Padding.XLarge, if UseDeviceInsetsResult1 == nil then 0 else UseDeviceInsetsResult1.bottom)
	local _UDim = UDim.new(0, if IsUseMomentOverlayInsetResultAbove then UseTokensResult.Padding.Medium + UseMomentOverlayInsetResult1 else Largest + UseMomentOverlayInsetResult1)
	
	if UseMomentOverlayInsetRatioResult ~= nil and UseMomentOverlayInsetResult > 0 then
		_UDim = MomentOverlayInsetContextModule.mapSlidingInsetPadding(UseMomentOverlayInsetRatioResult, UseMomentOverlayInsetResult, UseTokensResult.Padding.Medium)
	end
	local Data = {
		CreatorRow = ReactModule.createElement(View, {
			LayoutOrder = 1,
			tag = "row align-x-left align-y-center gap-small auto-xy"
		}, {
			Avatar = ReactModule.createElement(Skeleton, {
				LayoutOrder = 1,
				radius = Radius.Circle,
				Size = UDim2.fromOffset(MomentLayoutModule.AVATAR_SIZE, MomentLayoutModule.AVATAR_SIZE)
			}),
			Username = ReactModule.createElement(Skeleton, {
				LayoutOrder = 2,
				radius = Radius.Medium,
				Size = UDim2.fromOffset(MomentLayoutModule.USERNAME_SHIMMER.X, MomentLayoutModule.USERNAME_SHIMMER.Y)
			})
		}),
		Description = ReactModule.createElement(Skeleton, {
			LayoutOrder = 2,
			radius = Radius.Medium,
			Size = UDim2.fromOffset(if IsUseFormFactorResultMatch then 280 else 200, 14)
		}),
		Experience = ReactModule.createElement(Skeleton, {
			LayoutOrder = 3,
			radius = Radius.Medium,
			Size = UDim2.fromOffset(UseTokensResult.Size.Size_1000, UseTokensResult.Size.Size_1000)
		})
	}
	local BottomUiMaxSize = MomentLayoutModule.BOTTOM_UI_MAX_SIZE
	local Element = if UseDeviceInsetsResult1 == nil then ReactModule.createElement(View, {
		tag = "col align-x-left align-y-bottom gap-medium position-bottom-center anchor-bottom-center size-full-0 auto-y",
		testId = "--moments-moment-item-skeleton-info-frame",
		ZIndex = 2,
		padding = {
			top = UDim.new(0, UseTokensResult.Padding.XLarge),
			left = UDim.new(0, Margin),
			right = UDim.new(0, Margin),
			bottom = _UDim
		},
		sizeConstraint = { MaxSize = BottomUiMaxSize },
		onAbsoluteSizeChanged = UseResult
	}, Data) else ReactModule.createElement(View, {
		tag = "col align-x-left align-y-bottom gap-medium position-bottom-center anchor-bottom-center size-full-0 auto-y",
		testId = "--moments-moment-item-skeleton-info-frame",
		ZIndex = 2,
		padding = {
			top = UDim.new(0, UseTokensResult.Padding.XLarge),
			left = UDim.new(0, (math.max(Margin, UseDeviceInsetsResult1.left))),
			right = UDim.new(0, (math.max(Margin, UseDeviceInsetsResult1.right))),
			bottom = _UDim
		},
		sizeConstraint = { MaxSize = BottomUiMaxSize },
		onAbsoluteSizeChanged = UseResult
	}, Data)
	
	return ReactModule.createElement(View, {
		tag = "size-full clip bg-surface-0",
		LayoutOrder = p1.layoutOrder
	}, {
		Media = ReactModule.createElement(View, { tag = "size-full", ZIndex = 1 }, {
			Shimmer = ReactModule.createElement(Skeleton, { Size = UDim2.fromScale(1, 1) })
		}),
		Overlay = ReactModule.createElement(View, {
			tag = "position-bottom-center anchor-bottom-center size-full-0 auto-y",
			ZIndex = 2
		}, {
			Backdrop = ReactModule.createElement(GradientBackdrop, {
				rotation = 270,
				color3 = UseTokensResult.Color.Common.Scrim.Color3,
				size = UseBindingResult
			}),
			InfoFrame = Element
		})
	})
end