-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 7.3ms ]]

local ProgressLoading = script:FindFirstAncestor("ProgressLoading")
local Parent = ProgressLoading.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local LocalizationModule = require(Parent.Localization)
local InExperienceLocalesModule = require(Parent.InExperienceLocales)
local ResponsiveModule = require(Parent.Responsive)
local UseDeviceInsetsFunction = ResponsiveModule.useDeviceInsets
local UsePreferredInputFunction = ResponsiveModule.usePreferredInput
local GetBuilderIconForKeycodeFunction = FoundationModule.Utility.getBuilderIconForKeycode
local TiltLoadingScreenContentModule = require(script.Parent.TiltLoadingScreenContent)
local UseExperienceLoadingLifecycleModule = require(script.Parent.Hooks.useExperienceLoadingLifecycle)
local UseDeferredLoadingLifecycleModule = require(script.Parent.Hooks.useDeferredLoadingLifecycle)
local ConstantsModule = require(script.Parent.Constants)
local v1 = require(script.Parent.isTiltLoadingScreenEnabled)()
local FFlagIncreaseLoadingScreenOrder = require(Parent.SharedFlags).FFlagIncreaseLoadingScreenOrder
local FFlagTiltLoadingScreenConsoleHints = require(Parent.SharedFlags).FFlagTiltLoadingScreenConsoleHints
local FFlagTiltLoadingScreenEnterExitHold = require(Parent.SharedFlags).FFlagTiltLoadingScreenEnterExitHold
local FFlagTiltLoadingScreenDismissOnLoaded = require(Parent.SharedFlags).FFlagTiltLoadingScreenDismissOnLoaded
local FFlagTiltLoadingScreenDelayCancelButtonModule = require(ProgressLoading.Flags.FFlagTiltLoadingScreenDelayCancelButton)
local FIntTiltLoadingScreenCancelButtonDelaySecondsModule = require(ProgressLoading.Flags.FIntTiltLoadingScreenCancelButtonDelaySeconds)
local FFlagLoadingScreenRatingBadge = require(Parent.SharedFlags).FFlagLoadingScreenRatingBadge
local IsPioneerLaunchFunction = require(Parent.PioneerUtils).isPioneerLaunch
local ContextActionService = game:GetService("ContextActionService")
local LocalizationService = game:GetService("LocalizationService")
local UserGameSettings = UserSettings():GetService("UserGameSettings")
local _ = require(script.Parent.Types)
local _ = require(ProgressLoading.RatingDisplay.RatingDisplayTypes)

local function abortRatingDisplay(UseRefResult) --[[ Line: 37 | Recovered 2 calls inlined by the compiler ]]
	local Current = if UseRefResult then UseRefResult.current else nil
	
	if Current then
		Current.controller.abort()
	end
end

return function(p1)
	-- upvalues: v1 (copy), UseExperienceLoadingLifecycleModule (copy), FFlagLoadingScreenRatingBadge (copy), UseDeferredLoadingLifecycleModule (copy), UserGameSettings (copy), ReactModule (copy), FFlagTiltLoadingScreenConsoleHints (copy), UsePreferredInputFunction (copy), ResponsiveModule (copy), GetBuilderIconForKeycodeFunction (copy), UseDeviceInsetsFunction (copy), InExperienceLocalesModule (copy), LocalizationService (copy), FFlagTiltLoadingScreenDismissOnLoaded (copy), IsPioneerLaunchFunction (copy), ContextActionService (copy), FFlagTiltLoadingScreenDelayCancelButtonModule (copy), FIntTiltLoadingScreenCancelButtonDelaySecondsModule (copy), FFlagIncreaseLoadingScreenOrder (copy), ConstantsModule (copy), FoundationModule (copy), LocalizationModule (copy), TiltLoadingScreenContentModule (copy), FFlagTiltLoadingScreenEnterExitHold (copy), abortRatingDisplay (copy)
	if not v1 then
		return nil
	end
	local HasDeferredJoin = p1.deferredJoin ~= nil
	local UseExperienceLoadingLifecycleModuleResult = UseExperienceLoadingLifecycleModule(not HasDeferredJoin, p1.milestones, p1.onDismissComplete, if FFlagLoadingScreenRatingBadge then p1.ratingDisplay else nil)
	local UseDeferredLoadingLifecycleModuleResult, UseDeferredLoadingLifecycleModuleResult2 = UseDeferredLoadingLifecycleModule(HasDeferredJoin, if p1.deferredJoin then p1.deferredJoin.assetService else nil, p1.onCancel, if p1.deferredJoin then p1.deferredJoin.universeId else nil)
	local ReducedMotion = UserGameSettings.ReducedMotion
	local UseRefResult = ReactModule.useRef(p1.onCancel)
	UseRefResult.current = if HasDeferredJoin then UseDeferredLoadingLifecycleModuleResult2 else p1.onCancel
	local UseRefResult1 = if FFlagLoadingScreenRatingBadge then ReactModule.useRef(p1.ratingDisplay) else nil
	
	if UseRefResult1 then
		UseRefResult1.current = p1.ratingDisplay
	end
	local UsePreferredInputResult = if FFlagTiltLoadingScreenConsoleHints then UsePreferredInputFunction() else nil
	local IsUsePreferredInputResultMatch: boolean = FFlagTiltLoadingScreenConsoleHints and UsePreferredInputResult == ResponsiveModule.Input.Directional
	local BuilderIconForKeycode = if IsUsePreferredInputResultMatch then GetBuilderIconForKeycodeFunction(Enum.KeyCode.ButtonB) else nil
	local UseDeviceInsetsResult = UseDeviceInsetsFunction()
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: InExperienceLocalesModule (upval), LocalizationService (upval)
		return InExperienceLocalesModule.Localization.new(LocalizationService.RobloxLocaleId)
	end, {})
	local NoFFlagTiltLoadingScreenDismissOnLoaded = not FFlagTiltLoadingScreenDismissOnLoaded or UseExperienceLoadingLifecycleModuleResult.isVisible
	ReactModule.useEffect(function()
		-- upvalues: NoFFlagTiltLoadingScreenDismissOnLoaded (ref), IsPioneerLaunchFunction (upval), p1 (copy), ContextActionService (upval), FFlagLoadingScreenRatingBadge (upval), UseRefResult1 (copy), UseRefResult (copy), abortRatingDisplay (upval)
		if not NoFFlagTiltLoadingScreenDismissOnLoaded then return end
		if IsPioneerLaunchFunction() then return end
		local ContextActionService1 = p1.contextActionService or ContextActionService
		local Flag = false
		ContextActionService1:BindCoreAction("CancelGameLoad", function(_, UserInputState)
			-- upvalues: Flag (ref), FFlagLoadingScreenRatingBadge (upval), UseRefResult1 (upval), UseRefResult (upval), abortRatingDisplay (upval)
			if UserInputState == Enum.UserInputState.Begin then
				Flag = true
				
				return
			end
			if UserInputState == Enum.UserInputState.End and Flag then
				Flag = false
				
				if FFlagLoadingScreenRatingBadge then
					abortRatingDisplay(UseRefResult1)
				end
				if UseRefResult.current then
					UseRefResult.current(false, true)
				end
			end
		end, false, Enum.KeyCode.ButtonB)
		
		return function()
			-- upvalues: ContextActionService1 (copy)
			ContextActionService1:UnbindCoreAction("CancelGameLoad")
		end
	end, {
		p1.contextActionService,
		NoFFlagTiltLoadingScreenDismissOnLoaded
	})
	local Enabled = false
	
	if FFlagTiltLoadingScreenDelayCancelButtonModule then
		local UseStateResult2 = nil
		Enabled, UseStateResult2 = ReactModule.useState(false)
		ReactModule.useEffect(function()
			-- upvalues: FIntTiltLoadingScreenCancelButtonDelaySecondsModule (upval), UseStateResult2 (ref)
			local DelayedThread = task.delay(FIntTiltLoadingScreenCancelButtonDelaySecondsModule, UseStateResult2, true)
			
			return function()
				-- upvalues: DelayedThread (copy)
				task.cancel(DelayedThread)
			end
		end, {})
	end
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: ReducedMotion (copy)
		return { reducedMotion = ReducedMotion }
	end, { ReducedMotion })
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: FFlagLoadingScreenRatingBadge (upval), UseRefResult1 (copy), UseRefResult (copy), abortRatingDisplay (upval)
		if FFlagLoadingScreenRatingBadge then
			abortRatingDisplay(UseRefResult1)
		end
		if UseRefResult.current then
			UseRefResult.current(true)
		end
	end, {})
	
	if UseExperienceLoadingLifecycleModuleResult.isVisible then
		return ReactModule.createElement("ScreenGui", {
			IgnoreGuiInset = true,
			ClipToDeviceSafeArea = false,
			DisplayOrder = if p1.deferredJoin then p1.deferredJoin.displayOrder elseif FFlagIncreaseLoadingScreenOrder then ConstantsModule.DISPLAY_ORDER + 1 else ConstantsModule.DISPLAY_ORDER,
			OnTopOfCoreBlur = HasDeferredJoin,
			ScreenInsets = Enum.ScreenInsets.None,
			ZIndexBehavior = Enum.ZIndexBehavior.Sibling
		}, {
			Foundation = ReactModule.createElement(FoundationModule.FoundationProvider, {
				colorMode = FoundationModule.Enums.ColorMode.Dark,
				preferences = UseMemoResult1
			}, {
				Localization = ReactModule.createElement(LocalizationModule.LocalizationProvider, { localization = UseMemoResult }, {
					View = ReactModule.createElement(TiltLoadingScreenContentModule, {
						placeId = p1.placeId,
						destinationUniverseId = if p1.deferredJoin then p1.deferredJoin.universeId else nil,
						getJoiningUniverseId = p1.getJoiningUniverseId,
						milestones = if HasDeferredJoin then UseDeferredLoadingLifecycleModuleResult else UseExperienceLoadingLifecycleModuleResult.milestones,
						reducedMotion = ReducedMotion,
						isDismissing = UseExperienceLoadingLifecycleModuleResult.isDismissing,
						onEnterComplete = if HasDeferredJoin or not FFlagTiltLoadingScreenEnterExitHold then nil else UseExperienceLoadingLifecycleModuleResult.onEnterComplete,
						isDirectionalInput = IsUsePreferredInputResultMatch,
						gamepadCancelIcon = BuilderIconForKeycode,
						showCancelButton = if FFlagTiltLoadingScreenDelayCancelButtonModule then Enabled else nil,
						chromeReveal = UseExperienceLoadingLifecycleModuleResult.chromeReveal,
						onCancel = UseResult,
						safeAreaInsets = UseDeviceInsetsResult,
						ratingDisplay = if FFlagLoadingScreenRatingBadge then p1.ratingDisplay else nil
					})
				})
			})
		})
	else
		return nil
	end
end