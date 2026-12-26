-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local EditProfile = script:FindFirstAncestor("EditProfile")
local Parent = EditProfile.Parent
local ReactModule = require(Parent.React)
local UIBloxModule = require(Parent.UIBlox)
local AppPage = require(Parent.RobloxAppEnums).AppPage
local UseScreenSizeFunction = require(Parent.RobloxAppHooks).useScreenSize
local LocalizationModule = require(Parent.Localization)
local TextKeysModule = require(EditProfile.Common.TextKeys)
local FFlagEditProfileFixFocusNavigationModule = require(EditProfile.Flags.FFlagEditProfileFixFocusNavigation)
local FocusNavigatorWrapperModule = require(EditProfile.Utils.FocusNavigatorWrapper)
local InteractiveAlert = UIBloxModule.App.Dialog.Alert.InteractiveAlert
local UseLocalizationFunction = LocalizationModule.Hooks.useLocalization
local ButtonType = UIBloxModule.App.Button.Enum.ButtonType
local Character = utf8.char(57346)

return function(p1)
	-- upvalues: UseScreenSizeFunction (copy), UseLocalizationFunction (copy), TextKeysModule (copy), Character (copy), AppPage (copy), FFlagEditProfileFixFocusNavigationModule (copy), FocusNavigatorWrapperModule (copy), ReactModule (copy), InteractiveAlert (copy), ButtonType (copy)
	local UseScreenSizeResult = UseScreenSizeFunction()
	local UseLocalizationResult = UseLocalizationFunction({
		cancelButtonText = TextKeysModule.CancelButtonText,
		buy = TextKeysModule.Buy,
		insufficientFunds = TextKeysModule.InsufficientFunds,
		message = {
			TextKeysModule.InsufficientFundsMessage,
			icon = Character,
			rbx = p1.navigation.getParam("robux")
		}
	})
	
	local function onClose()
		-- upvalues: p1 (copy)
		p1.navigation.goBack()
	end
	
	local function OnActivated()
		-- upvalues: p1 (copy), AppPage (upval)
		p1.navigation.navigate(AppPage.PurchaseRobux)
	end
	
	if FFlagEditProfileFixFocusNavigationModule then
		return FocusNavigatorWrapperModule({ onClose = onClose }, {
			ReactModule.createElement(InteractiveAlert, {
				screenSize = UseScreenSizeResult,
				title = UseLocalizationResult.insufficientFunds,
				bodyText = UseLocalizationResult.message,
				buttonStackInfo = {
					buttons = {
						{
							buttonType = ButtonType.Secondary,
							props = {
								onActivated = onClose,
								text = UseLocalizationResult.cancelButtonText
							}
						},
						{
							buttonType = ButtonType.PrimarySystem,
							props = {
								onActivated = OnActivated,
								text = UseLocalizationResult.buy
							}
						}
					}
				}
			})
		})
	else
		return ReactModule.createElement(InteractiveAlert, {
			screenSize = UseScreenSizeResult,
			title = UseLocalizationResult.insufficientFunds,
			bodyText = UseLocalizationResult.message,
			buttonStackInfo = {
				buttons = {
					{
						buttonType = ButtonType.Secondary,
						props = {
							onActivated = onClose,
							text = UseLocalizationResult.cancelButtonText
						}
					},
					{
						buttonType = ButtonType.PrimarySystem,
						props = {
							onActivated = OnActivated,
							text = UseLocalizationResult.buy
						}
					}
				}
			}
		})
	end
end