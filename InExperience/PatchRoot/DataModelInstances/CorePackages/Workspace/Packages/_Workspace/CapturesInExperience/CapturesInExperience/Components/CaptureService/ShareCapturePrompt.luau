-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.6ms ]]

local Parent = script.Parent.Parent.Parent
local Parent1 = Parent.Parent
local FoundationModule = require(Parent1.Foundation)
local LocalizationModule = require(Parent1.Localization)
local ReactModule = require(Parent1.React)
local RoactUtilsModule = require(Parent1.RoactUtils)
local RobloxAppHooksModule = require(Parent1.RobloxAppHooks)
local UIBloxModule = require(Parent1.UIBlox)
local View = FoundationModule.View
local ButtonType = UIBloxModule.App.Button.Enum.ButtonType
local InteractiveAlert = UIBloxModule.App.Dialog.Alert.InteractiveAlert
local UseAnalyticsModule = require(Parent.Analytics.useAnalytics)
local UseDispatchFunction = RoactUtilsModule.Hooks.RoactRodux.useDispatch
local UseLocalizationFunction = LocalizationModule.Hooks.useLocalization
local UsePinInputStateWhileOpenModule = require(Parent.Hooks.usePinInputStateWhileOpen)
local UseScreenSizeFunction = RobloxAppHooksModule.useScreenSize
local CapturePromptItemModule = require(Parent.Components.CaptureService.CapturePromptItem)
local EventNamesModule = require(Parent.Analytics.EventNames)
local ShareCapturePromptFinishedModule = require(Parent.Thunks.ShareCapturePromptFinished)
local _ = require(Parent.Types)
local FFlagCapturePermissionsPromptFreeMouseModule = require(Parent.Flags.FFlagCapturePermissionsPromptFreeMouse)

return function(p1)
	-- upvalues: UseAnalyticsModule (copy), UseDispatchFunction (copy), UseScreenSizeFunction (copy), ReactModule (copy), UseLocalizationFunction (copy), UsePinInputStateWhileOpenModule (copy), FFlagCapturePermissionsPromptFreeMouseModule (copy), EventNamesModule (copy), ShareCapturePromptFinishedModule (copy), ButtonType (copy), View (copy), CapturePromptItemModule (copy), InteractiveAlert (copy)
	local UseAnalyticsModuleResult = UseAnalyticsModule()
	local UseDispatchResult = UseDispatchFunction()
	local UseScreenSizeResult = UseScreenSizeFunction()
	local UseStateResult, UseStateResult2 = ReactModule.useState(Vector2.new(0, 0))
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(Vector2.new(0, 0))
	local UseStateResult3, UseStateResult2_2 = ReactModule.useState(Vector2.new(0, 0))
	local Content = p1.promptData.content
	local IsU13LocalSavePrompt = p1.promptData.isU13LocalSavePrompt
	local NoEnableInputDelayed = p1.enableInputDelayed == nil or p1.enableInputDelayed
	local IsVideoCapture = typeof(Content) == "Content" and (Content.Object ~= nil and Content.Object:IsA("VideoCapture"))
	local UseLocalizationResult = UseLocalizationFunction({
		no = "Feature.Captures.Action.NoThanks",
		saveBodyText = "Feature.Captures.Body.SaveCapturesPrompt",
		saveTitle = "Feature.Captures.Title.SaveCapturesPrompt",
		saveYes = "Feature.Captures.Action.Save",
		shareBodyText = "Feature.Captures.Body.ShareCapturePrompt",
		shareTitle = "Feature.Captures.Title.ShareCapturePrompt",
		shareYes = "Feature.Captures.Action.Share"
	})
	local SaveBodyText = if IsU13LocalSavePrompt then UseLocalizationResult.saveBodyText else UseLocalizationResult.shareBodyText
	local SaveTitle = if IsU13LocalSavePrompt then UseLocalizationResult.saveTitle else UseLocalizationResult.shareTitle
	local SaveYes = if IsU13LocalSavePrompt then UseLocalizationResult.saveYes else UseLocalizationResult.shareYes
	UsePinInputStateWhileOpenModule(FFlagCapturePermissionsPromptFreeMouseModule)
	ReactModule.useEffect(function()
		-- upvalues: IsU13LocalSavePrompt (copy), UseAnalyticsModuleResult (copy), EventNamesModule (upval), IsVideoCapture (copy)
		if not IsU13LocalSavePrompt then
			UseAnalyticsModuleResult.fireEvent(EventNamesModule.ShareCapturePromptViewed)
			
			if IsVideoCapture then
				UseAnalyticsModuleResult.fireEvent(EventNamesModule.ShareCapturePromptVideoPrompted)
			end
		end
	end, {
		UseAnalyticsModuleResult.fireEvent,
		IsU13LocalSavePrompt,
		IsVideoCapture
	})
	local UseResult = ReactModule.useCallback(function(Frame)
		-- upvalues: UseStateResult2 (copy)
		UseStateResult2(Frame.AbsoluteSize)
	end, { UseStateResult2 })
	local UseResult1 = ReactModule.useCallback(function(Frame)
		-- upvalues: UseStateResult2_1 (copy)
		UseStateResult2_1(Frame.AbsoluteSize)
	end, { UseStateResult2_1 })
	local UseResult2 = ReactModule.useCallback(function()
		-- upvalues: IsU13LocalSavePrompt (copy), UseAnalyticsModuleResult (copy), EventNamesModule (upval), IsVideoCapture (copy), UseDispatchResult (copy), ShareCapturePromptFinishedModule (upval), p1 (copy)
		if not IsU13LocalSavePrompt then
			UseAnalyticsModuleResult.fireEvent(EventNamesModule.ShareCapturePromptAccepted)
			
			if IsVideoCapture then
				UseAnalyticsModuleResult.fireEvent(EventNamesModule.ShareCapturePromptVideoAccepted)
			end
		end
		UseDispatchResult(ShareCapturePromptFinishedModule(p1.promptId, p1.promptData, true))
	end, {
		UseAnalyticsModuleResult.fireEvent, UseDispatchResult, IsU13LocalSavePrompt,
		IsVideoCapture, p1.promptData, p1.promptId
	})
	local UseResult3 = ReactModule.useCallback(function()
		-- upvalues: IsU13LocalSavePrompt (copy), UseAnalyticsModuleResult (copy), EventNamesModule (upval), IsVideoCapture (copy), UseDispatchResult (copy), ShareCapturePromptFinishedModule (upval), p1 (copy)
		if not IsU13LocalSavePrompt then
			UseAnalyticsModuleResult.fireEvent(EventNamesModule.ShareCapturePromptRejected)
			
			if IsVideoCapture then
				UseAnalyticsModuleResult.fireEvent(EventNamesModule.ShareCapturePromptVideoRejected)
			end
		end
		UseDispatchResult(ShareCapturePromptFinishedModule(p1.promptId, p1.promptData, false))
	end, {
		UseAnalyticsModuleResult.fireEvent, UseDispatchResult, IsU13LocalSavePrompt,
		IsVideoCapture, p1.promptData, p1.promptId
	})
	local UseResult4 = ReactModule.useCallback(function(p2)
		-- upvalues: UseStateResult2_2 (copy)
		UseStateResult2_2(p2.Resolution)
	end, { UseStateResult2_2 })
	
	return ReactModule.createElement(InteractiveAlert, {
		isMiddleContentFocusable = false,
		bodyText = SaveBodyText,
		buttonStackInfo = ReactModule.useMemo(function()
			-- upvalues: UseResult3 (copy), UseLocalizationResult (copy), ButtonType (upval), NoEnableInputDelayed (copy), UseResult2 (copy), SaveYes (copy)
			return {
				buttons = {
					{
						isDefaultChild = true,
						props = {
							onActivated = UseResult3,
							text = UseLocalizationResult.no
						}
					},
					{
						isDefaultChild = false,
						buttonType = ButtonType.PrimarySystem,
						props = {
							delayInputSeconds = 2,
							enableInputDelayed = NoEnableInputDelayed,
							isDelayedInput = NoEnableInputDelayed,
							onActivated = UseResult2,
							text = SaveYes
						}
					}
				}
			}
		end, {
			NoEnableInputDelayed,
			UseLocalizationResult,
			UseResult2,
			UseResult3,
			SaveYes
		}),
		middleContent = ReactModule.useCallback(function()
			-- upvalues: UseStateResult (copy), UseStateResult1 (copy), UseScreenSizeResult (copy), ReactModule (upval), View (upval), UseResult1 (copy), CapturePromptItemModule (upval), Content (copy)
			return ReactModule.createElement(View, {
				Size = UDim2.new(1, 0, 0, 200),
				sizeConstraint = {
					MaxSize = Vector2.new(math.huge, UseScreenSizeResult.Y - 80 - (UseStateResult.Y - UseStateResult1.Y))
				},
				onAbsoluteSizeChanged = UseResult1
			}, {
				CapturePromptItem = ReactModule.createElement(CapturePromptItemModule, {
					isSelected = true,
					showCheckbox = false,
					content = Content,
					updateSelected = function() end
				})
			})
		end, {
			UseStateResult,
			Content,
			UseStateResult1,
			UseResult4,
			UseStateResult3
		}),
		onAbsoluteSizeChanged = UseResult,
		position = UDim2.fromScale(0.5, 0.5),
		screenSize = UseScreenSizeResult,
		title = SaveTitle
	})
end