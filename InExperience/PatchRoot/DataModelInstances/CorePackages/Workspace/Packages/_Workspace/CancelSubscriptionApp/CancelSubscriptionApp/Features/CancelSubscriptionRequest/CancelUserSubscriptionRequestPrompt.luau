-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local Parent = script:FindFirstAncestor("CancelSubscriptionApp").Parent
local ReactModule = require(Parent.React)
local UIBloxModule = require(Parent.UIBlox)
local InteractiveAlert = UIBloxModule.App.Dialog.Alert.InteractiveAlert
local ButtonType = UIBloxModule.App.Button.Enum.ButtonType
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local UseScreenSizeFunction = require(Parent.EconomyCommonCoreScriptHooks).useScreenSize
local Config = {
	heading = "CoreScripts.CancelUserSubscriptionPrompt.RequestPrompt.Heading",
	bodyText = "CoreScripts.CancelUserSubscriptionPrompt.RequestPrompt.Body",
	noButtonText = "CoreScripts.CancelUserSubscriptionPrompt.RequestPrompt.DontCancelButton",
	yesButtonText = "CoreScripts.CancelUserSubscriptionPrompt.RequestPrompt.YesCancelButton"
}

return function(p1)
	-- upvalues: UseLocalizationFunction (copy), Config (copy), ReactModule (copy), InteractiveAlert (copy), ButtonType (copy), UseScreenSizeFunction (copy)
	local UseLocalizationResult = UseLocalizationFunction(Config)
	
	return ReactModule.createElement(InteractiveAlert, {
		title = UseLocalizationResult.heading,
		bodyText = UseLocalizationResult.bodyText:gsub("{date}", p1.expirationDate),
		buttonStackInfo = {
			forcedFillDirection = Enum.FillDirection.Horizontal,
			buttons = {
				{
					isDefaultChild = true,
					props = {
						onActivated = p1.onCancel or function() end,
						text = UseLocalizationResult.noButtonText,
						delayInputSeconds = 0.75,
						[ReactModule.Tag] = "data-testid=CancelSubscriptionApp_DontCancelButton"
					}
				},
				{
					isDefaultChild = false,
					buttonType = ButtonType.PrimarySystem,
					props = {
						onActivated = p1.onConfirm or function() end,
						text = UseLocalizationResult.yesButtonText,
						delayInputSeconds = 0.75,
						[ReactModule.Tag] = "data-testid=CancelSubscriptionApp_YesCancelButton"
					}
				}
			}
		},
		position = UDim2.fromScale(0.5, 0.5),
		screenSize = UseScreenSizeFunction()
	})
end