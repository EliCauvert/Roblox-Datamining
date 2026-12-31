local Parent = script:FindFirstAncestor("AmpUpsell").Parent
local ReactModule = require(Parent.React)
local UseScreenSizeFunction = require(Parent.RobloxAppHooks).useScreenSize
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local UIBloxModule = require(Parent.UIBlox)
local FoundationModule = require(Parent.Foundation)
local IconSize = FoundationModule.Enums.IconSize
local Loading = FoundationModule.Loading
local InteractiveAlert = UIBloxModule.App.Dialog.Alert.InteractiveAlert
local ButtonType = UIBloxModule.App.Button.Enum.ButtonType
local AuthButtonClickFunction = require(Parent.AuthAnalytics).Events.authButtonClick
local FFlagAgeCheckModalsFocusNav = require(Parent.SharedFlags).FFlagAgeCheckModalsFocusNav
local UseFAEModalFocusNavModule = if FFlagAgeCheckModalsFocusNav then require(script.Parent.useFAEModalFocusNav) else nil

return function(p1)
	-- upvalues: UseScreenSizeFunction (copy), UseLocalizationFunction (copy), ReactModule (copy), AuthButtonClickFunction (copy), Loading (copy), IconSize (copy), FFlagAgeCheckModalsFocusNav (copy), UseFAEModalFocusNavModule (copy), InteractiveAlert (copy), ButtonType (copy)
	local OnCancelFunction = p1.onCancel
	local SessionId = p1.sessionId
	local EntryPointEventCtx = p1.entryPointEventCtx
	local UseScreenSizeResult = UseScreenSizeFunction()
	local AmpFAEUpsellModalLoadingTitle = UseLocalizationFunction({
		title = "Amp.FAEUpsell.Modal.Loading.Title",
		bodyText = "Amp.FAEUpsell.Modal.Loading.Text",
		cancelBtn = "Amp.FAEUpsell.Modal.Loading.ButtonCancel"
	})
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: AuthButtonClickFunction (upval), EntryPointEventCtx (copy), SessionId (copy), OnCancelFunction (copy)
		AuthButtonClickFunction(EntryPointEventCtx, "faeLoadingCancel", SessionId)
		OnCancelFunction()
	end, { OnCancelFunction, SessionId, EntryPointEventCtx })
	local UseFAEModalFocusNavModuleResult = if FFlagAgeCheckModalsFocusNav then UseFAEModalFocusNavModule(UseResult) else nil
	local Element = ReactModule.createElement(InteractiveAlert, {
		screenSize = UseScreenSizeResult,
		title = AmpFAEUpsellModalLoadingTitle.title,
		bodyText = AmpFAEUpsellModalLoadingTitle.bodyText,
		buttonStackInfo = {
			disableGamepadRefs = if FFlagAgeCheckModalsFocusNav then true else nil,
			buttons = {
				{
					buttonType = ButtonType.Secondary,
					props = {
						onActivated = UseResult,
						text = AmpFAEUpsellModalLoadingTitle.cancelBtn,
						buttonRef = if FFlagAgeCheckModalsFocusNav then UseFAEModalFocusNavModuleResult.defaultFocusRef else nil
					}
				}
			}
		},
		middleContent = ReactModule.useCallback(function()
			-- upvalues: ReactModule (upval), Loading (upval), IconSize (upval)
			return ReactModule.createElement("Frame", {
				BackgroundTransparency = 1,
				Size = UDim2.new(1, 0, 0, 80)
			}, {
				Spinner = ReactModule.createElement(Loading, {
					size = IconSize.Medium,
					Position = UDim2.fromScale(0.5, 0.5),
					AnchorPoint = Vector2.new(0.5, 0.5)
				})
			})
		end, {})
	})
	
	return if FFlagAgeCheckModalsFocusNav then UseFAEModalFocusNavModuleResult.wrap(Element) else Element
end