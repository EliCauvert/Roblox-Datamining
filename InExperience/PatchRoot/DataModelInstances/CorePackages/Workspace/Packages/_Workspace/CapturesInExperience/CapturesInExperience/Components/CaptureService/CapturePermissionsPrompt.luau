-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local Parent = script.Parent.Parent.Parent
local Parent1 = Parent.Parent
local FoundationModule = require(Parent1.Foundation)
local LocalizationModule = require(Parent1.Localization)
local ReactModule = require(Parent1.React)
local RoactUtilsModule = require(Parent1.RoactUtils)
local RobloxAppHooksModule = require(Parent1.RobloxAppHooks)
local UIBloxModule = require(Parent1.UIBlox)
local Text = FoundationModule.Text
local ButtonType = UIBloxModule.App.Button.Enum.ButtonType
local InteractiveAlert = UIBloxModule.App.Dialog.Alert.InteractiveAlert
local UseDispatchFunction = RoactUtilsModule.Hooks.RoactRodux.useDispatch
local UseLocalizationFunction = LocalizationModule.Hooks.useLocalization
local UseScreenSizeFunction = RobloxAppHooksModule.useScreenSize
local PermissionPromptFinishedModule = require(Parent.Thunks.PermissionPromptFinished)

return function(p1)
	-- upvalues: UseDispatchFunction (copy), UseLocalizationFunction (copy), UseScreenSizeFunction (copy), ReactModule (copy), PermissionPromptFinishedModule (copy), ButtonType (copy), Text (copy), InteractiveAlert (copy)
	local UseDispatchResult = UseDispatchFunction()
	local UseLocalizationResult = UseLocalizationFunction({
		allowAccessToCapturesTitle = "Feature.Captures.Title.AllowAccessToCaptures",
		allowAccessToCapturesBody = "Feature.Captures.Body.AllowAccessToCaptures",
		allow = "Feature.Captures.Action.Allow",
		dontAllow = "Feature.Captures.Action.DontAllow"
	})
	local UseScreenSizeResult = UseScreenSizeFunction()
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseDispatchResult (copy), PermissionPromptFinishedModule (upval), p1 (copy)
		UseDispatchResult(PermissionPromptFinishedModule(p1.promptId, true))
	end, { p1.promptId })
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: UseDispatchResult (copy), PermissionPromptFinishedModule (upval), p1 (copy)
		UseDispatchResult(PermissionPromptFinishedModule(p1.promptId, false))
	end, { p1.promptId })
	
	return ReactModule.createElement(InteractiveAlert, {
		isMiddleContentFocusable = false,
		buttonStackInfo = ReactModule.useMemo(function()
			-- upvalues: ButtonType (upval), UseResult (copy), UseLocalizationResult (copy), UseResult1 (copy)
			return {
				buttons = {
					{
						isDefaultChild = false,
						buttonType = ButtonType.PrimarySystem,
						props = {
							onActivated = UseResult,
							text = UseLocalizationResult.allow
						}
					},
					{
						isDefaultChild = true,
						props = {
							onActivated = UseResult1,
							text = UseLocalizationResult.dontAllow
						}
					}
				}
			}
		end, { UseResult, UseResult1 }),
		middleContent = ReactModule.useCallback(function()
			-- upvalues: ReactModule (upval), Text (upval), UseLocalizationResult (copy)
			return ReactModule.createElement(Text, {
				tag = "size-full-1200 text-align-x-center text-body-large text-wrap",
				Text = UseLocalizationResult.allowAccessToCapturesBody
			})
		end, {}),
		position = UDim2.fromScale(0.5, 0.5),
		screenSize = UseScreenSizeResult,
		title = UseLocalizationResult.allowAccessToCapturesTitle
	})
end