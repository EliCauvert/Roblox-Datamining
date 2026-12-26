-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 7.1ms ]]

local SocialUpsell = script:FindFirstAncestor("SocialUpsell")
local Parent = SocialUpsell.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local ResponsiveModule = require(Parent.Responsive)
local AppBloxModule = require(Parent.AppBlox)
local DisplayModule = require(Parent.Display)
local SignalsReactModule = require(Parent.SignalsReact)
local ReactFocusNavigationModule = require(Parent.ReactFocusNavigation)
local ReactUtilsModule = require(Parent.ReactUtils)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local UseSelectorFunction = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local HttpService = game:GetService("HttpService")
local FFlagEnableAEGIS2CommsFAEUpsell = require(Parent.SharedFlags).FFlagEnableAEGIS2CommsFAEUpsell
local FFlagAgeVerificationFocusNav = require(Parent.SharedFlags).FFlagAgeVerificationFocusNav
local FocusNavigationUtilsModule = if FFlagAgeVerificationFocusNav then require(Parent.FocusNavigationUtils) else nil
local InputHandlersModule = if FFlagAgeVerificationFocusNav then require(Parent.InputHandlers) else nil
local SocialUpsellAnalyticsModule = require(SocialUpsell.Analytics.SocialUpsellAnalytics)
local _ = require(SocialUpsell.Analytics.Enum.UpsellEntrySurfaceType)
local UpsellComponentModule = require(SocialUpsell.Analytics.Enum.UpsellComponent)
local _ = require(SocialUpsell.Enum.SocialUpsellType)
local ConstantsModule = require(SocialUpsell.Constants)
local SocialLuaAnalyticsModule = require(Parent.SocialLuaAnalytics)
local BannerBadge = AppBloxModule.BannerBadge
local EventTypes = SocialLuaAnalyticsModule.Analytics.Enums.EventTypes
local FIntMaxDaysToShowCountDownLabelModule = require(SocialUpsell.Flag.FIntMaxDaysToShowCountDownLabel)
local FIntMinDaysToShowCountdownLabelModule = require(SocialUpsell.Flag.FIntMinDaysToShowCountdownLabel)
local UseSocialUpsellOverlayControllerModule = require(SocialUpsell.Hooks.useSocialUpsellOverlayController)
local FocusNavigationEventNameEnum = if FFlagAgeVerificationFocusNav then FocusNavigationUtilsModule.FocusNavigationEventNameEnum else nil
local Map = if FFlagAgeVerificationFocusNav then {
	[Enum.KeyCode.ButtonB] = FocusNavigationEventNameEnum.NavigateBack,
	[Enum.KeyCode.Escape] = FocusNavigationEventNameEnum.NavigateBack
} else nil
local MinHeightFor = ResponsiveModule.BreakpointConfig.getMinHeightFor(ResponsiveModule.Keys.Medium)
local BadgeVariant = FoundationModule.Enums.BadgeVariant
local ButtonVariant = FoundationModule.Enums.ButtonVariant
local Dialog = FoundationModule.Dialog
local DialogSize = FoundationModule.Enums.DialogSize
local IconName = FoundationModule.Enums.IconName
local Text = FoundationModule.Text
local View = FoundationModule.View
local Image = FoundationModule.Image
local UseScaledValueFunction = FoundationModule.Hooks.useScaledValue
local Flags = { isInExperience = true }

local function getDayLeft(DeadlineUtcTimestamp, p1)
	-- upvalues: FIntMinDaysToShowCountdownLabelModule (copy), FIntMaxDaysToShowCountDownLabelModule (copy)
	if not DeadlineUtcTimestamp or DeadlineUtcTimestamp == 0 then
		return nil
	end
	local FlooredDeadlineUtcTimestamp = math.floor((DeadlineUtcTimestamp - os.time()) / 86400)
	
	if FlooredDeadlineUtcTimestamp < FIntMinDaysToShowCountdownLabelModule or FIntMaxDaysToShowCountDownLabelModule < FlooredDeadlineUtcTimestamp then
		return nil
	elseif FlooredDeadlineUtcTimestamp < 1 then
		return p1.dayLeft
	else
		return p1.daysLeft:gsub("{(.-)}", { daysLeft = tostring(FlooredDeadlineUtcTimestamp) })
	end
end

local GetViewportSize = if FFlagEnableAEGIS2CommsFAEUpsell then DisplayModule.GetDisplayStore(false).getViewportSize else nil

return function(p1)
	-- upvalues: Flags (copy), UseSocialUpsellOverlayControllerModule (copy), ReactModule (copy), UseScaledValueFunction (copy), ReactFocusNavigationModule (copy), ReactUtilsModule (copy), HttpService (copy), SocialUpsellAnalyticsModule (copy), UpsellComponentModule (copy), UseLocalizationFunction (copy), getDayLeft (copy), FFlagEnableAEGIS2CommsFAEUpsell (copy), SignalsReactModule (copy), GetViewportSize (ref), UseSelectorFunction (copy), MinHeightFor (copy), EventTypes (copy), ConstantsModule (copy), FFlagAgeVerificationFocusNav (copy), InputHandlersModule (copy), Map (copy), FocusNavigationEventNameEnum (copy), ButtonVariant (copy), Dialog (copy), DialogSize (copy), View (copy), Image (copy), BannerBadge (copy), FoundationModule (copy), IconName (copy), BadgeVariant (copy), Text (copy)
	local p2 = p1 or Flags
	local UseSocialUpsellOverlayControllerModuleResult = UseSocialUpsellOverlayControllerModule(p2.isInExperience)
	local UseRefResult = ReactModule.useRef(nil)
	local _Vector2 = Vector2.new(UseScaledValueFunction(320), UseScaledValueFunction(180))
	local UseDefaultFocusBehaviorResult, UseDefaultFocusBehaviorResult2 = ReactFocusNavigationModule.useDefaultFocusBehavior()
	local UseRefResult1 = ReactModule.useRef(nil)
	local UseComposedRefResult = ReactUtilsModule.useComposedRef(UseDefaultFocusBehaviorResult2, UseRefResult1)
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult1 (copy)
		if UseRefResult1.current then
			local ScrollingFrame = UseRefResult1.current:FindFirstChildWhichIsA("ScrollingFrame", true)
			
			if ScrollingFrame then
				ScrollingFrame.Selectable = false
			end
		end
	end, {})
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: p2 (copy), HttpService (upval)
		return p2.impressionId or HttpService:GenerateGUID(false)
	end, {
		p2.impressionId,
		p2.upsellEntrySurface,
		p2.upsellPurpose,
		p2.upsellEntryComponent
	})
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: SocialUpsellAnalyticsModule (upval), p2 (copy), UpsellComponentModule (upval)
		return SocialUpsellAnalyticsModule.evaluateUpsellStage(p2.upsellEntrySurface, UpsellComponentModule.Modal, p2.upsellEntryComponent)
	end, { p2.upsellEntrySurface, p2.upsellEntryComponent })
	local UseLocalizationResult = UseLocalizationFunction({
		daysLeft = "Feature.FAE.Label.DaysLeft",
		dayLeft = "Feature.FAE.Label.DayLeft"
	})
	local UseMemoResult2 = ReactModule.useMemo(function()
		-- upvalues: p2 (copy), getDayLeft (upval), UseLocalizationResult (copy)
		if p2.countDownBadge then
			return getDayLeft(p2.countDownBadge.deadlineUtcTimestamp, UseLocalizationResult)
		else
			return nil
		end
	end, { p2.countDownBadge, UseLocalizationResult })
	local UseMemoResult3 = ReactModule.useMemo(function()
		-- upvalues: p2 (copy), UseMemoResult2 (copy)
		return if p2.countDownBadge then if p2.countDownBadge.text then p2.countDownBadge.text else UseMemoResult2 else nil
	end, { UseMemoResult2, p2.countDownBadge })
	local IsMinHeightForBelow = MinHeightFor <= (if FFlagEnableAEGIS2CommsFAEUpsell then SignalsReactModule.useSignalState(GetViewportSize) else UseSelectorFunction(function(p3)
		return p3.ScreenSize
	end)).Y
	ReactModule.useEffect(function()
		-- upvalues: UseMemoResult (copy), UseRefResult (copy), SocialUpsellAnalyticsModule (upval), EventTypes (upval), p2 (copy), UseMemoResult1 (copy), UpsellComponentModule (upval)
		if UseMemoResult and UseRefResult.current ~= UseMemoResult then
			SocialUpsellAnalyticsModule.logUpsellEvent(EventTypes.SocialUpsellShown, {
				upsellPurpose = p2.upsellPurpose,
				upsellEntrySurface = p2.upsellEntrySurface,
				upsellStage = UseMemoResult1,
				upsellImpressionId = UseMemoResult,
				upsellComponent = UpsellComponentModule.Modal,
				upsellEntryComponent = p2.upsellEntryComponent
			})
			UseRefResult.current = UseMemoResult
		end
	end, {
		p2.upsellEntrySurface,
		p2.upsellPurpose,
		UseMemoResult,
		UseMemoResult1,
		p2.upsellEntryComponent
	})
	local UseResult = ReactModule.useCallback(function(Btn)
		-- upvalues: SocialUpsellAnalyticsModule (upval), EventTypes (upval), p2 (copy), UseMemoResult1 (copy), UseMemoResult (copy), UpsellComponentModule (upval)
		SocialUpsellAnalyticsModule.logUpsellEvent(EventTypes.SocialUpsellButtonClick, {
			upsellPurpose = p2.upsellPurpose,
			upsellEntrySurface = p2.upsellEntrySurface,
			upsellStage = UseMemoResult1,
			upsellImpressionId = UseMemoResult,
			upsellComponent = UpsellComponentModule.Modal,
			btn = Btn,
			upsellEntryComponent = p2.upsellEntryComponent
		})
	end, {
		p2.upsellEntrySurface,
		p2.upsellPurpose,
		UseMemoResult,
		UseMemoResult1,
		p2.upsellEntryComponent
	})
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: UseResult (copy), ConstantsModule (upval), p2 (copy)
		UseResult(ConstantsModule.UPSELL_OVERLAY_BUTTON_ACTION.Primary)
		p2.primaryAction.onActivated()
	end, { p2.primaryAction, UseResult })
	local UseResult2 = ReactModule.useCallback(function()
		-- upvalues: UseResult (copy), ConstantsModule (upval), UseSocialUpsellOverlayControllerModuleResult (copy), p2 (copy)
		UseResult(ConstantsModule.UPSELL_OVERLAY_BUTTON_ACTION.Dismiss)
		UseSocialUpsellOverlayControllerModuleResult.closeSocialOverlay()
		
		if p2.onClose then
			p2.onClose()
		end
	end, {
		UseResult,
		p2.onClose,
		UseSocialUpsellOverlayControllerModuleResult.closeSocialOverlay
	})
	local UseComposedRefResult1 = UseDefaultFocusBehaviorResult2
	
	if FFlagAgeVerificationFocusNav then
		local UseMemoResult4 = ReactModule.useMemo(function()
			-- upvalues: InputHandlersModule (upval), UseResult2 (copy)
			return InputHandlersModule.onRelease(function(p3)
				-- upvalues: UseResult2 (upval)
				UseResult2()
				p3:cancel()
			end)
		end, { UseResult2 })
		UseComposedRefResult1 = ReactUtilsModule.useComposedRef(UseDefaultFocusBehaviorResult2, (ReactFocusNavigationModule.useEventHandler(FocusNavigationEventNameEnum.NavigateBack, UseMemoResult4, nil, (ReactFocusNavigationModule.useEventMap(Map)))))
	end
	local UseMemoResult5 = ReactModule.useMemo(function()
		-- upvalues: p2 (copy), ButtonVariant (upval), UseResult1 (copy), UseDefaultFocusBehaviorResult (copy)
		local List = {}
		table.insert(List, {
			text = p2.primaryAction.text,
			variant = ButtonVariant.Emphasis,
			onActivated = UseResult1,
			ref = UseDefaultFocusBehaviorResult
		})
		
		return List
	end, {
		UseResult1,
		p2.primaryAction,
		UseDefaultFocusBehaviorResult
	})
	local Element = ReactModule.createElement(Dialog.Root, {
		hasBackdrop = true,
		closeOnClickOutside = true,
		size = DialogSize.Medium,
		onClose = UseResult2,
		ref = if FFlagAgeVerificationFocusNav then UseRefResult1 else UseComposedRefResult
	}, {
		DialogContent = ReactModule.createElement(Dialog.Content, {}, {
			Content = ReactModule.createElement(View, {
				tag = "col auto-y size-full-0 gap-medium padding-top-xlarge",
				LayoutOrder = 1
			}, {
				Image = if p2.imageId and IsMinHeightForBelow then ReactModule.createElement(Image, {
					tag = "size-full-full self-center content-emphasis",
					aspectRatio = 1.7777777777777777,
					Image = p2.imageId,
					sizeConstraint = { MaxSize = _Vector2 }
				}) else nil,
				Badge = if UseMemoResult3 then ReactModule.createElement(BannerBadge, {
					LayoutOrder = 1,
					icon = {
						variant = FoundationModule.Enums.IconVariant.Filled,
						position = FoundationModule.Enums.IconPosition.Left,
						name = IconName.Clock
					},
					text = UseMemoResult3,
					variant = BadgeVariant.Neutral
				}) else nil,
				TextContainer = ReactModule.createElement(View, {
					tag = "col gap-medium size-full-0 auto-y padding-right-xxlarge padding-bottom-xsmall",
					LayoutOrder = 2
				}, {
					Title = if p2.title then ReactModule.createElement(View, { tag = "size-full-0 auto-y", LayoutOrder = 2 }, {
						TitleText = ReactModule.createElement(Text, {
							tag = "size-full-0 auto-y content-emphasis text-wrap text-align-x-left text-heading-medium",
							Text = p2.title
						})
					}) else nil,
					BodyText = if p2.bodyText then ReactModule.createElement(Text, {
						tag = "size-full-0 auto-y text-wrap text-align-x-left text-body-medium",
						LayoutOrder = 3,
						Text = p2.bodyText
					}) else nil
				})
			})
		}),
		DialogActions = ReactModule.createElement(Dialog.Actions, {
			LayoutOrder = if UseMemoResult3 then 3 else 4,
			actions = UseMemoResult5
		})
	})
	
	if FFlagAgeVerificationFocusNav then
		return ReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			Size = UDim2.fromScale(1, 1),
			ref = UseComposedRefResult1
		}, { Dialog = Element })
	else
		return Element
	end
end