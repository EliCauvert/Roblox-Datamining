-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local EditProfile = script:FindFirstAncestor("EditProfile")
local Parent = EditProfile.Parent
local ReactModule = require(Parent.React)
local UIBloxModule = require(Parent.UIBlox)
local InteractiveAlert = UIBloxModule.App.Dialog.Alert.InteractiveAlert
local UseScreenSizeFunction = require(Parent.RobloxAppHooks).useScreenSize
local TextKeysModule = require(EditProfile.Common.TextKeys)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local ButtonType = UIBloxModule.App.Button.Enum.ButtonType
local FFlagEditProfileFixFocusNavigationModule = require(EditProfile.Flags.FFlagEditProfileFixFocusNavigation)
local UseDisplayNameTextModule = require(EditProfile.Hooks.useDisplayNameText)
local FocusNavigatorWrapperModule = require(EditProfile.Utils.FocusNavigatorWrapper)

return function(p1)
	-- upvalues: UseScreenSizeFunction (copy), UseDisplayNameTextModule (copy), UseLocalizationFunction (copy), TextKeysModule (copy), FFlagEditProfileFixFocusNavigationModule (copy), FocusNavigatorWrapperModule (copy), ReactModule (copy), InteractiveAlert (copy), ButtonType (copy)
	local UseScreenSizeResult = UseScreenSizeFunction()
	local UseDisplayNameTextModuleResult = UseDisplayNameTextModule()
	local UseLocalizationResult = UseLocalizationFunction({ OK = TextKeysModule.OK })
	
	local function onClose()
		-- upvalues: p1 (copy)
		p1.navigation.goBack()
	end
	
	if FFlagEditProfileFixFocusNavigationModule then
		return FocusNavigatorWrapperModule({ onClose = onClose }, {
			ReactModule.createElement(InteractiveAlert, {
				screenSize = UseScreenSizeResult,
				title = UseDisplayNameTextModuleResult.displayNameEditMessage,
				bodyText = UseDisplayNameTextModuleResult.displayNameCoolDownMessage,
				buttonStackInfo = {
					buttons = {
						{
							buttonType = ButtonType.PrimarySystem,
							props = { onActivated = onClose, text = UseLocalizationResult.OK }
						}
					}
				}
			})
		})
	else
		return ReactModule.createElement(InteractiveAlert, {
			screenSize = UseScreenSizeResult,
			title = UseDisplayNameTextModuleResult.displayNameEditMessage,
			bodyText = UseDisplayNameTextModuleResult.displayNameCoolDownMessage,
			buttonStackInfo = {
				buttons = {
					{
						buttonType = ButtonType.PrimarySystem,
						props = { onActivated = onClose, text = UseLocalizationResult.OK }
					}
				}
			}
		})
	end
end