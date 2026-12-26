-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local Parent = script:FindFirstAncestor("AppBlox").Parent
local CentralOverlayModule = require(Parent.CentralOverlay)
local _ = require(Parent.Foundation)
local LocalizationModule = require(Parent.Localization)
local ReactModule = require(Parent.React)
local RoactUtilsModule = require(Parent.RoactUtils)
local RobloxAppEnumsModule = require(Parent.RobloxAppEnums)
local SharedFlagsModule = require(Parent.SharedFlags)
local CloseCentralOverlayFunction = CentralOverlayModule.Thunks.CloseCentralOverlay
local SetCentralOverlayFunction = CentralOverlayModule.Actions.SetCentralOverlay
local UseLocalizationFunction = LocalizationModule.Hooks.useLocalization
local UseDispatchFunction = RoactUtilsModule.Hooks.RoactRodux.useDispatch
local CentralOverlayType = RobloxAppEnumsModule.CentralOverlayType
local _ = require(script.Parent.CheckboxFeedbackFormModal)
local SnackbarWrapperModule = require(script.Parent.SnackbarWrapper)
local FFlagLuaAppNotInterestedMobileSnackbar = SharedFlagsModule.FFlagLuaAppNotInterestedMobileSnackbar

return ReactModule.memo(function(p1)
	-- upvalues: UseDispatchFunction (copy), UseLocalizationFunction (copy), ReactModule (copy), SetCentralOverlayFunction (copy), CentralOverlayType (copy), CloseCentralOverlayFunction (copy), SnackbarWrapperModule (copy), FFlagLuaAppNotInterestedMobileSnackbar (copy)
	local UseDispatchResult = UseDispatchFunction()
	local UseLocalizationResult = UseLocalizationFunction({
		giveFeedback = "Feature.GameDetails.Action.GiveFeedback",
		helpUsImprove = "Feature.GameDetails.Message.HelpImproveExperience"
	})
	
	return ReactModule.createElement(SnackbarWrapperModule, {
		autoDismissDelaySeconds = 5,
		titleText = p1.toastTitle or UseLocalizationResult.helpUsImprove,
		icon = p1.toastIcon,
		buttonText = if FFlagLuaAppNotInterestedMobileSnackbar and p1.hideToastButton then nil else p1.toastButtonText or UseLocalizationResult.giveFeedback,
		onButtonActivated = ReactModule.useCallback(function()
			-- upvalues: p1 (copy), UseDispatchResult (copy), SetCentralOverlayFunction (upval), CentralOverlayType (upval)
			if p1.onToastActivated then
				task.spawn(p1.onToastActivated)
			end
			UseDispatchResult(SetCentralOverlayFunction(CentralOverlayType.CheckboxFeedbackFormModal, p1.feedbackFormProps))
		end, {
			p1.onToastActivated,
			UseDispatchResult,
			p1.feedbackFormProps
		}),
		closeSnackbar = ReactModule.useCallback(function()
			-- upvalues: p1 (copy), UseDispatchResult (copy), CloseCentralOverlayFunction (upval)
			if p1.onToastDismissed then
				task.spawn(p1.onToastDismissed)
			end
			UseDispatchResult(CloseCentralOverlayFunction())
		end, { p1.onToastDismissed, UseDispatchResult })
	})
end)