local CorePackages = game:GetService("CorePackages")
local UIBloxModule = require(CorePackages.Packages.UIBlox)
local ButtonType = UIBloxModule.App.Button.Enum.ButtonType
local InteractiveAlert = UIBloxModule.App.Dialog.Alert.InteractiveAlert
local Overlay = UIBloxModule.App.Dialog.Overlay
local RobloxTranslatorModule = require(CorePackages.Workspace.Packages.RobloxTranslator)
local IconsControlsKeysXboxA = UIBloxModule.App.ImageSet.Images["icons/controls/keys/xboxA"]
local RoactUtilsModule = require(CorePackages.Workspace.Packages.RoactUtils)
local UseIsGamepadFunction = RoactUtilsModule.Hooks.useIsGamepad
local UseDispatchFunction = RoactUtilsModule.Hooks.RoactRodux.useDispatch
local ReactModule = require(CorePackages.Packages.React)
local Parent = script.Parent.Parent
local CloseOpenPromptModule = require(Parent.Actions.CloseOpenPrompt)
local FFlagIECClosePromptOnTimeoutModule = require(Parent.Flags.FFlagIECClosePromptOnTimeout)
local FFlagUseSignalsForPublishAssetPromptModule = require(Parent.Flags.FFlagUseSignalsForPublishAssetPrompt)
local GetIECPublishPromptStoreModule = if FFlagUseSignalsForPublishAssetPromptModule then require(Parent.Stores.GetIECPublishPromptStore) else nil

return function(p1)
	-- upvalues: UseIsGamepadFunction (copy), FFlagIECClosePromptOnTimeoutModule (copy), FFlagUseSignalsForPublishAssetPromptModule (copy), UseDispatchFunction (copy), GetIECPublishPromptStoreModule (copy), CloseOpenPromptModule (copy), ReactModule (copy), Overlay (copy), InteractiveAlert (copy), RobloxTranslatorModule (copy), ButtonType (copy), IconsControlsKeysXboxA (copy)
	local UseIsGamepadResult = UseIsGamepadFunction()
	local IsIsTimeout: boolean = FFlagIECClosePromptOnTimeoutModule and p1.isTimeout == true
	local UseDispatchResult = if FFlagUseSignalsForPublishAssetPromptModule then nil else UseDispatchFunction()
	
	return ReactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		ZIndex = 3,
		Size = UDim2.fromScale(1, 1)
	}, {
		Overlay = ReactModule.createElement(Overlay, { showGradient = false, ZIndex = 3 }),
		InteractiveAlertWrapper = ReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			ZIndex = 4,
			Size = UDim2.fromScale(1, 1)
		}, {
			InteractiveAlert = ReactModule.createElement(InteractiveAlert, {
				title = if FFlagIECClosePromptOnTimeoutModule then RobloxTranslatorModule:FormatByKey(if IsIsTimeout then "CoreScripts.PublishAssetPrompt.Heading.CreationTimeout" else "CoreScripts.PublishAssetPrompt.Heading.CreationError") else "Something Went Wrong",
				bodyText = if FFlagIECClosePromptOnTimeoutModule then RobloxTranslatorModule:FormatByKey(if IsIsTimeout then "CoreScripts.PublishAssetPrompt.Description.PurchaseWindowExpired" else "CoreScripts.PublishAssetPrompt.Description.CreationError") else "Your creation could not be created due to an error. A report has been sent to the developer of this experience.",
				screenSize = p1.screenSize,
				buttonStackInfo = {
					buttons = {
						{
							buttonType = ButtonType.PrimarySystem,
							props = {
								onActivated = function()
									-- upvalues: FFlagUseSignalsForPublishAssetPromptModule (upval), GetIECPublishPromptStoreModule (upval), UseDispatchResult (ref), CloseOpenPromptModule (upval)
									if FFlagUseSignalsForPublishAssetPromptModule then
										GetIECPublishPromptStoreModule(false).closeOpenPrompt()
										
										return
									else
										UseDispatchResult(CloseOpenPromptModule())
									end
								end,
								text = RobloxTranslatorModule:FormatByKey("InGame.CommonUI.Button.Ok"),
								inputIcon = UseIsGamepadResult and IconsControlsKeysXboxA or nil
							}
						}
					}
				}
			})
		})
	})
end