local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local FoundationModule = require(Parent.Foundation)
local LocalizationModule = require(Parent.Localization)
local ReactModule = require(Parent.React)
local SignalsReactModule = require(Parent.SignalsReact)
local ComponentsModule = require(Parent.DictationCore.Components)
local ConstantsModule = require(Parent.DictationCore.Constants)
local LinkingProtocolModule = require(Parent.LinkingProtocol)
local AutoDismissSnackbarModule = require(BuildExperience.Components.AutoDismissSnackbar.AutoDismissSnackbar)
local GetPlayButtonStoreModule = require(BuildExperience.Stores.GetPlayButtonStore)
local LocalizationStringsModule = require(BuildExperience.LocalizationStrings)
local FFlagExpChatDictationU13PolicyToastModule = require(BuildExperience.Flags.FFlagExpChatDictationU13PolicyToast)
local DictationU13NoticeLatchModule = require(BuildExperience.utils.dictationU13NoticeLatch)
local DictationU13PolicyLatchModule = require(BuildExperience.utils.dictationU13PolicyLatch)
local IsLocalUserUnder13Module = require(BuildExperience.utils.isLocalUserUnder13)
local _ = require(script.Parent.createComposerDictationTelemetry)
local UseChatComposerDictationModule = require(script.Parent.useChatComposerDictation)
local _ = require(script.Parent.useReleaseFocusOnDownSwipe)
local DictationState = ConstantsModule.DictationState
local Default = LinkingProtocolModule.LinkingProtocol.default
local SettingsRoute = LinkingProtocolModule.Enums.SettingsRoute
local DictationErrorReason = ConstantsModule.DictationErrorReason
local UseLocalizationFunction = LocalizationModule.Hooks.useLocalization

return function(Frame)
	-- upvalues: UseLocalizationFunction (copy), LocalizationStringsModule (copy), ReactModule (copy), DictationErrorReason (copy), Default (copy), SettingsRoute (copy), FFlagExpChatDictationU13PolicyToastModule (copy), DictationU13NoticeLatchModule (copy), IsLocalUserUnder13Module (copy), DictationU13PolicyLatchModule (copy), UseChatComposerDictationModule (copy), SignalsReactModule (copy), DictationState (copy), GetPlayButtonStoreModule (copy), ConstantsModule (copy), FoundationModule (copy), ComponentsModule (copy), AutoDismissSnackbarModule (copy)
	local UseLocalizationResult = UseLocalizationFunction({
		failed = LocalizationStringsModule.CHAT_DICTATION_FAILED,
		languageUnsupported = LocalizationStringsModule.CHAT_DICTATION_LANGUAGE_UNSUPPORTED,
		noMicAccess = LocalizationStringsModule.CHAT_DICTATION_NO_MIC_ACCESS,
		openSettings = LocalizationStringsModule.CHAT_OPEN_SETTINGS,
		u13Notice = LocalizationStringsModule.CHAT_DICTATION_U13_BODY,
		u13PolicyNotice = LocalizationStringsModule.CHAT_DICTATION_U13_POLICY_BODY
	})
	local OnNoticeChangedFunction = Frame.onNoticeChanged
	local UseRefResult = ReactModule.useRef(nil)
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseRefResult (copy), OnNoticeChangedFunction (copy)
		if UseRefResult.current ~= nil then
			pcall(task.cancel, UseRefResult.current)
			UseRefResult.current = nil
		end
		if OnNoticeChangedFunction ~= nil then
			OnNoticeChangedFunction(nil)
		end
	end, { OnNoticeChangedFunction })
	local UseResult1 = ReactModule.useCallback(function(p1, Delay)
		-- upvalues: OnNoticeChangedFunction (copy), UseRefResult (copy)
		if OnNoticeChangedFunction == nil then return end
		if UseRefResult.current ~= nil then
			pcall(task.cancel, UseRefResult.current)
		end
		OnNoticeChangedFunction(p1)
		UseRefResult.current = task.delay(Delay, function()
			-- upvalues: UseRefResult (upval), OnNoticeChangedFunction (upval)
			UseRefResult.current = nil
			OnNoticeChangedFunction(nil)
		end)
	end, { OnNoticeChangedFunction })
	ReactModule.useEffect(function()
		-- upvalues: UseResult (copy)
		return UseResult
	end, { UseResult })
	local UseStateResult, UseStateResult2 = ReactModule.useState(nil)
	local UseRefResult1 = ReactModule.useRef(0)
	local UseRefResult2 = ReactModule.useRef(true)
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult2 (copy)
		UseRefResult2.current = true
		
		return function()
			-- upvalues: UseRefResult2 (upval)
			UseRefResult2.current = false
		end
	end, {})
	local UseResult2 = ReactModule.useCallback(function(Title, Action)
		-- upvalues: UseRefResult1 (copy), UseStateResult2 (copy)
		UseRefResult1.current += 1
		UseStateResult2({
			title = Title,
			action = Action,
			shownCount = UseRefResult1.current
		})
	end, {})
	local UseResult3 = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2 (copy)
		UseStateResult2(nil)
	end, {})
	local UseResult4 = ReactModule.useCallback(function()
		-- upvalues: UseResult1 (copy), UseLocalizationResult (copy)
		UseResult1(UseLocalizationResult.failed, 5)
	end, { UseResult1, UseLocalizationResult.failed })
	local Telemetry = Frame.telemetry
	local UseChatComposerDictationModuleResult, UseChatComposerDictationModuleResult2 = UseChatComposerDictationModule({
		getText = Frame.getText,
		onTextChanged = Frame.onTextChanged,
		isDisabled = Frame.isDisabled,
		onTranscript = Frame.onTranscript,
		onEmptyTranscript = UseResult4,
		onNoSpeech = UseResult4,
		onError = ReactModule.useCallback(function(LanguageUnsupported)
			-- upvalues: DictationErrorReason (upval), UseLocalizationResult (copy), Default (upval), SettingsRoute (upval), UseResult2 (copy), UseRefResult2 (copy), UseResult1 (copy)
			if LanguageUnsupported == DictationErrorReason.PermissionDenied then
				local NoMicAccess = UseLocalizationResult.noMicAccess
				local OpenSettings = UseLocalizationResult.openSettings
				local Success, Result = pcall(function()
					-- upvalues: Default (upval), SettingsRoute (upval)
					return Default:supportsSwitchToSettingsApp(SettingsRoute.Microphone)
				end)
				
				if Success then
					Result:andThen(function(Enabled)
						-- upvalues: UseRefResult2 (upval), UseResult2 (upval), NoMicAccess (copy), OpenSettings (copy), Default (upval), SettingsRoute (upval)
						if UseRefResult2.current then
							UseResult2(NoMicAccess, if Enabled == true then {
								text = OpenSettings,
								onActivated = function()
									-- upvalues: Default (upval), SettingsRoute (upval)
									Default:switchToSettingsApp(SettingsRoute.Microphone):catch(function() end)
								end
							} else nil)
							
							return
						end
					end, function()
						-- upvalues: UseRefResult2 (upval), UseResult2 (upval), NoMicAccess (copy)
						if UseRefResult2.current then
							UseResult2(NoMicAccess, nil)
						end
					end)
					
					return
				else
					UseResult2(NoMicAccess, nil)
					
					return
				end
			elseif LanguageUnsupported == DictationErrorReason.LanguageUnsupported then
				UseResult1(UseLocalizationResult.languageUnsupported, 5)
				
				return
			else
				UseResult1(UseLocalizationResult.failed, 5)
			end
		end, {
			UseResult1, UseResult2, UseLocalizationResult.noMicAccess,
			UseLocalizationResult.openSettings, UseLocalizationResult.languageUnsupported,
			UseLocalizationResult.failed
		}),
		onPermissionResolved = ReactModule.useCallback(function(p1)
			-- upvalues: FFlagExpChatDictationU13PolicyToastModule (upval), DictationU13NoticeLatchModule (upval), IsLocalUserUnder13Module (upval), UseResult2 (copy), UseLocalizationResult (copy)
			if FFlagExpChatDictationU13PolicyToastModule and p1 == "granted" and not DictationU13NoticeLatchModule.hasShown() and IsLocalUserUnder13Module() then
				DictationU13NoticeLatchModule.markShown()
				UseResult2(UseLocalizationResult.u13Notice, nil)
				
				return
			end
		end, { UseResult2, UseLocalizationResult.u13Notice }),
		onRecordingStart = ReactModule.useCallback(function()
			-- upvalues: FFlagExpChatDictationU13PolicyToastModule (upval), IsLocalUserUnder13Module (upval), DictationU13PolicyLatchModule (upval), UseLocalizationResult (copy), UseResult2 (copy), LocalizationStringsModule (upval)
			if FFlagExpChatDictationU13PolicyToastModule and IsLocalUserUnder13Module() and not DictationU13PolicyLatchModule.hasBeenTold() then
				DictationU13PolicyLatchModule.markTold()
				local U13PolicyNotice = UseLocalizationResult.u13PolicyNotice
				UseResult2(if U13PolicyNotice == nil or U13PolicyNotice == "" or U13PolicyNotice == LocalizationStringsModule.CHAT_DICTATION_U13_POLICY_BODY then "To send messages with your voice, we'll process your audio and delete it right away, per our privacy policy." else U13PolicyNotice, nil)
				
				return
			end
		end, { UseResult2, UseLocalizationResult.u13PolicyNotice }),
		telemetry = Telemetry
	})
	local TextBoxRef = Frame.textBoxRef
	local StartDictationFunction = UseChatComposerDictationModuleResult.startDictation
	local UseResult5 = ReactModule.useCallback(function(p1)
		-- upvalues: TextBoxRef (copy), UseResult (copy), StartDictationFunction (copy)
		if TextBoxRef ~= nil and TextBoxRef.current ~= nil then
			TextBoxRef.current.releaseFocus()
		end
		UseResult()
		StartDictationFunction(p1)
	end, { TextBoxRef, StartDictationFunction, UseResult })
	local UseResult6 = ReactModule.useCallback(function(p1)
		-- upvalues: UseChatComposerDictationModuleResult2 (copy), Telemetry (copy), UseResult5 (copy)
		if UseChatComposerDictationModuleResult2 then return end
		if Telemetry ~= nil then
			Telemetry.logMicTap("composer")
		end
		UseResult5(p1)
	end, {
		UseChatComposerDictationModuleResult2,
		Telemetry,
		UseResult5
	})
	local UseSignalStateResult = SignalsReactModule.useSignalState(UseChatComposerDictationModuleResult.getDictationState)
	local OnBusyChangedFunction = Frame.onBusyChanged
	local UseChatComposerDictationModuleResult2_1 = UseChatComposerDictationModuleResult2 or UseSignalStateResult ~= DictationState.Idle
	ReactModule.useEffect(function()
		-- upvalues: OnBusyChangedFunction (copy), UseChatComposerDictationModuleResult2_1 (copy)
		if OnBusyChangedFunction == nil then
			return nil
		else
			OnBusyChangedFunction(UseChatComposerDictationModuleResult2_1)
			
			return function()
				-- upvalues: OnBusyChangedFunction (upval)
				OnBusyChangedFunction(false)
			end
		end
	end, {
		UseChatComposerDictationModuleResult2_1,
		OnBusyChangedFunction
	})
	local PlayButtonStoreModule = GetPlayButtonStoreModule()
	local UseSignalStateResult1 = SignalsReactModule.useSignalState(PlayButtonStoreModule.getIsDictationRequested)
	local IsDisabled = Frame.isDisabled
	ReactModule.useEffect(function()
		-- upvalues: UseSignalStateResult1 (copy), PlayButtonStoreModule (copy), IsDisabled (copy), UseChatComposerDictationModuleResult2 (copy), UseChatComposerDictationModuleResult (copy), DictationState (upval), Telemetry (copy), UseResult5 (copy), ConstantsModule (upval)
		if not UseSignalStateResult1 then return end
		PlayButtonStoreModule.setIsDictationRequested(false)
		
		if not IsDisabled and not UseChatComposerDictationModuleResult2 and UseChatComposerDictationModuleResult.getDictationState(false) == DictationState.Idle and not UseChatComposerDictationModuleResult.getIsMicInUseElsewhere(false) then
			if Telemetry ~= nil then
				Telemetry.logMicTap("shell_mic")
			end
			UseResult5(ConstantsModule.DictationMode.Standard)
		end
	end, {
		UseSignalStateResult1, IsDisabled, UseChatComposerDictationModuleResult2,
		PlayButtonStoreModule, UseChatComposerDictationModuleResult.getDictationState,
		UseResult5, Telemetry
	})
	
	return ReactModule.createElement(FoundationModule.View, { tag = "auto-xy", LayoutOrder = Frame.LayoutOrder }, {
		Mic = ReactModule.createElement(ComponentsModule.MicButton, {
			testId = "ChatComposer.Dictation",
			getDictationState = UseChatComposerDictationModuleResult.getDictationState,
			getIsMicInUseElsewhere = UseChatComposerDictationModuleResult.getIsMicInUseElsewhere,
			onStart = UseResult6,
			onStop = UseChatComposerDictationModuleResult.stopDictation,
			countdownProgress = UseChatComposerDictationModuleResult.bindings.countdownProgress,
			isDictationEligible = not Frame.isDisabled,
			size = FoundationModule.Enums.InputSize.Small
		}),
		Snackbar = if UseStateResult == nil then nil else ReactModule.createElement(ReactModule.Fragment, nil, {
			[`Shown{UseStateResult.shownCount}`] = ReactModule.createElement(AutoDismissSnackbarModule, {
				autoDismissSeconds = 8,
				testId = "ChatComposer.Dictation.Snackbar",
				title = UseStateResult.title,
				action = UseStateResult.action,
				onClose = UseResult3
			})
		})
	})
end