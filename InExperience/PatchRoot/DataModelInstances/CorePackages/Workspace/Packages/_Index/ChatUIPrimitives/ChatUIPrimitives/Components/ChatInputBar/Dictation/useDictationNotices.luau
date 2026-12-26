-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.4ms ]]

local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local Parent = ChatUIPrimitives.Parent
local ReactModule = require(Parent.React)
local SetUIBloxToastFunction = require(Parent.NotificationModalsManager).SetUIBloxToast
local LinkingProtocolModule = require(Parent.LinkingProtocol)
local SharedFlagsModule = require(Parent.SharedFlags)
local ConstantsModule = require(Parent.DictationCore.Constants)
local _ = require(Parent.DictationCore.useDictationInputBar)
local UseInExperienceLocalizationModule = require(ChatUIPrimitives.Hooks.useInExperienceLocalization)
local IsLocalUserUnder13Module = require(script.Parent.isLocalUserUnder13)
local U13PolicyToastStorageModule = require(Parent.ExpChatShared.U13PolicyToastStorage)
local Default = LinkingProtocolModule.LinkingProtocol.default
local SettingsRoute = LinkingProtocolModule.Enums.SettingsRoute
local DictationErrorReason = ConstantsModule.DictationErrorReason
local FFlagEnableRetryForLinkingProtocolFetch = SharedFlagsModule.FFlagEnableRetryForLinkingProtocolFetch
local FIntLinkingProtocolFetchRetries = SharedFlagsModule.FIntLinkingProtocolFetchRetries
local FIntLinkingProtocolFetchTimeoutMS = SharedFlagsModule.FIntLinkingProtocolFetchTimeoutMS
local LinkingResumeOnDataModelThreadEngineFeature = SharedFlagsModule.FFlagExpChatDictationMicToastFix and game:GetEngineFeature("LinkingResumeOnDataModelThread")

local function openMicSettings()
	-- upvalues: Default (copy), SettingsRoute (copy)
	Default:switchToSettingsApp(SettingsRoute.Microphone)
end

local function supportsMicSettingsLink(p1): boolean
	-- upvalues: FFlagEnableRetryForLinkingProtocolFetch (copy), FIntLinkingProtocolFetchRetries (copy), Default (copy), SettingsRoute (copy), FIntLinkingProtocolFetchTimeoutMS (copy)
	if not FFlagEnableRetryForLinkingProtocolFetch then
		local v1, v2 = Default:supportsSwitchToSettingsApp(SettingsRoute.Microphone):await()
		
		return v1 and v2 == true
	end
	local v3 = false
	local Enabled = nil
	
	for _ = 0, FIntLinkingProtocolFetchRetries do
		local SpawnedThread = task.spawn(function()
			-- upvalues: v3 (ref), Enabled (ref), Default (upval), SettingsRoute (upval)
			v3, Enabled = Default:supportsSwitchToSettingsApp(SettingsRoute.Microphone):await()
		end)
		p1.current = SpawnedThread
		task.wait(FIntLinkingProtocolFetchTimeoutMS / 1000)
		
		if coroutine.status(SpawnedThread) ~= "dead" then
			task.cancel(SpawnedThread)
		end
		if Enabled ~= nil then break end
	end
	return v3 and Enabled == true
end

local SequenceNumber = 0

return function(p2)
	-- upvalues: ReactModule (copy), LinkingResumeOnDataModelThreadEngineFeature (copy), supportsMicSettingsLink (copy), UseInExperienceLocalizationModule (copy), IsLocalUserUnder13Module (copy), U13PolicyToastStorageModule (copy), SetUIBloxToastFunction (copy), SequenceNumber (ref), DictationErrorReason (copy), openMicSettings (copy)
	local UseRefResult = ReactModule.useRef(false)
	ReactModule.useEffect(function()
		-- upvalues: p2 (copy), LinkingResumeOnDataModelThreadEngineFeature (upval), supportsMicSettingsLink (upval), UseRefResult (copy)
		if p2 and LinkingResumeOnDataModelThreadEngineFeature then
			local Config = { current = nil }
			local SpawnedThread = task.spawn(function()
				-- upvalues: supportsMicSettingsLink (upval), Config (copy), UseRefResult (upval)
				local Success, Result = pcall(supportsMicSettingsLink, Config)
				UseRefResult.current = Success and Result
			end)
			
			return function()
				-- upvalues: UseRefResult (upval), SpawnedThread (copy), Config (copy)
				UseRefResult.current = false
				task.cancel(SpawnedThread)
				local Current = Config.current
				
				if Current then
					pcall(task.cancel, Current)
				end
			end
		else
			return nil
		end
	end, { p2 })
	local UseInExperienceLocalizationModuleResult = UseInExperienceLocalizationModule()
	local UseRefResult1 = ReactModule.useRef(false)
	local UseRefResult2 = ReactModule.useRef(false)
	
	return {
		onSessionStarted = ReactModule.useCallback(function()
			-- upvalues: UseRefResult1 (copy), IsLocalUserUnder13Module (upval), U13PolicyToastStorageModule (upval), SetUIBloxToastFunction (upval), UseInExperienceLocalizationModuleResult (copy)
			if UseRefResult1.current then return end
			UseRefResult1.current = true
			
			if IsLocalUserUnder13Module() and not U13PolicyToastStorageModule.hasBeenShown() then
				U13PolicyToastStorageModule.markShown()
				SetUIBloxToastFunction({
					toastTitle = UseInExperienceLocalizationModuleResult("CoreScripts.TextChat.ChatWindow.TranscriptionU13MicAccessToastHeader"),
					toastSubtitle = UseInExperienceLocalizationModuleResult("CoreScripts.TextChat.ChatWindow.TranscriptionU13MicAccessToastBody"),
					onActivated = function() end
				})
			end
		end, { UseInExperienceLocalizationModuleResult }),
		onPermissionResolved = ReactModule.useCallback(function(p3, _)
			-- upvalues: UseRefResult2 (copy), IsLocalUserUnder13Module (upval), UseRefResult1 (copy), SetUIBloxToastFunction (upval), UseInExperienceLocalizationModuleResult (copy)
			if p3 == "granted" and not UseRefResult2.current and IsLocalUserUnder13Module() then
				UseRefResult2.current = true
				UseRefResult1.current = true
				SetUIBloxToastFunction({
					toastTitle = UseInExperienceLocalizationModuleResult("CoreScripts.TextChat.ChatWindow.TranscriptionU13MicAccessToastHeader"),
					toastSubtitle = UseInExperienceLocalizationModuleResult("CoreScripts.TextChat.ChatWindow.TranscriptionU13MicAccessToastBody")
				})
			end
		end, { UseInExperienceLocalizationModuleResult }),
		onError = ReactModule.useCallback(function(_, LanguageUnsupported, _)
			-- upvalues: SequenceNumber (upval), DictationErrorReason (upval), UseRefResult (copy), SetUIBloxToastFunction (upval), UseInExperienceLocalizationModuleResult (copy), openMicSettings (upval)
			SequenceNumber += 1
			
			if LanguageUnsupported == DictationErrorReason.PermissionDenied then
				local Current = UseRefResult.current
				SetUIBloxToastFunction({
					toastTitle = UseInExperienceLocalizationModuleResult("CoreScripts.TextChat.ChatWindow.TranscriptionNoMicAccessToastHeader"),
					toastSubtitle = UseInExperienceLocalizationModuleResult(if Current then "CoreScripts.TextChat.ChatWindow.TranscriptionNoMicAccessToastBody" else "CoreScripts.TextChat.ChatWindow.TranscriptionNoMicAccessToastBodyAlternate"),
					sequenceNumber = SequenceNumber,
					onActivated = if Current then openMicSettings else nil
				})
			else
				SetUIBloxToastFunction({
					toastTitle = UseInExperienceLocalizationModuleResult(if LanguageUnsupported == DictationErrorReason.LanguageUnsupported then "CoreScripts.TextChat.ChatWindow.TranscriptionLanguageUnsupported" else "CoreScripts.TextChat.ChatWindow.TranscriptionFailed"),
					sequenceNumber = SequenceNumber
				})
			end
		end, { UseInExperienceLocalizationModuleResult })
	}
end