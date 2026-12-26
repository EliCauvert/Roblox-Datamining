-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 7.5ms ]]

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local Parent = GenericAbuseReporting.Parent
local GuiService = game:GetService("GuiService")
local ReactModule = require(Parent.React)
local _ = require(Parent.RobloxAppEnums)
local UseDeviceOrientationFunction = require(Parent.RobloxAppHooks).useDeviceOrientation
local InlineEventTypeModule = require(Parent.OnPlatformSurveys.InlineEventType)
local InlineSurveyModule = require(Parent.OnPlatformSurveys.InlineSurvey)
local InlineSurveyPresetModule = require(Parent.OnPlatformSurveys.InlineSurveyPreset)
local AbuseReportErrorBoundaryModule = require(GenericAbuseReporting.BeduiV2.Components.AbuseReportErrorBoundary)
local GetIsInExpSceneSelectionAvailableModule = require(GenericAbuseReporting.BeduiV2.Components.Nodes.getIsInExpSceneSelectionAvailable)
local GetUsersModule = require(GenericAbuseReporting.BeduiV2.Loaders.getUsers)
local _ = require(GenericAbuseReporting.BeduiV2.Loaders.LoaderContext)
local RecentlyLeftSignalsModule = require(GenericAbuseReporting.BeduiV2.Utils.Signals.recentlyLeftSignals)
local SendBoundaryErrorTelemetryModule = require(GenericAbuseReporting.BeduiV2.Analytics.sendBoundaryErrorTelemetry)
local UseInExpCustomSubmitModule = require(GenericAbuseReporting.BeduiV2.Hooks.useInExpCustomSubmit)
local UseInExpCustomSubmitFunction = UseInExpCustomSubmitModule.useInExpCustomSubmit
local UseInExpClientActionHandlersFunction = UseInExpCustomSubmitModule.useInExpClientActionHandlers
local _ = require(GenericAbuseReporting.BeduiV2.Hooks.AbuseSheetFlow.AbuseSheetFlowTypes)
local _ = require(GenericAbuseReporting.BeduiV2.Hooks.AbuseSheetFlow.fetchConfigWithAttributes)
local DynamicReportV2InExpErrorModule = require(script.Parent.DynamicReportV2InExpError)
local DynamicReportV2InExpLoadingModule = require(script.Parent.DynamicReportV2InExpLoading)
local AbuseReportContentInExpModule = require(script.Parent.AbuseReportContentInExp)
local UseDynamicInExpConfigFunction = require(script.Parent.useDynamicInExpConfig).useDynamicInExpConfig
local UseInExpConfigLoadingSkeletonFunction = require(script.Parent.useInExpConfigLoadingSkeleton).useInExpConfigLoadingSkeleton
local _ = require(GenericAbuseReporting.BeduiV2.Hooks.AbuseSheetFlow.useAbuseSheetFlow)
local UseIsVoiceChatReportableFunction = require(script.Parent.useIsVoiceChatReportable).useIsVoiceChatReportable
local _ = require(GenericAbuseReporting.BeduiV2.Utils.appendReportAnythingTags)
local FFlagAbuseReportInExpShowConfigLoadingSkeletonModule = require(GenericAbuseReporting.Flags.FFlagAbuseReportInExpShowConfigLoadingSkeleton)
local FFlagInlineSurveyOnInExpReportModule = require(GenericAbuseReporting.Flags.FFlagInlineSurveyOnInExpReport)
local FFlagAbuseReportInExpPlayerListV3 = require(Parent.SharedFlags).FFlagAbuseReportInExpPlayerListV3
local FFlagAbuseReportSubmissionTargetV4 = require(Parent.SharedFlags).FFlagAbuseReportSubmissionTargetV4
local FFlagAbuseReportVoiceMute = require(Parent.SharedFlags).FFlagAbuseReportVoiceMute
local FFlagAbuseReportListTabsV6Module = require(GenericAbuseReporting.Flags.FFlagAbuseReportListTabsV6)

return ReactModule.memo(function(p1)
	-- upvalues: ReactModule (copy), UseIsVoiceChatReportableFunction (copy), GetIsInExpSceneSelectionAvailableModule (copy), FFlagAbuseReportListTabsV6Module (copy), UseDynamicInExpConfigFunction (copy), UseDeviceOrientationFunction (copy), GuiService (copy), FFlagAbuseReportInExpShowConfigLoadingSkeletonModule (copy), UseInExpConfigLoadingSkeletonFunction (copy), GetUsersModule (copy), FFlagAbuseReportInExpPlayerListV3 (copy), RecentlyLeftSignalsModule (copy), FFlagAbuseReportSubmissionTargetV4 (copy), UseInExpClientActionHandlersFunction (copy), UseInExpCustomSubmitFunction (copy), FFlagInlineSurveyOnInExpReportModule (copy), SendBoundaryErrorTelemetryModule (copy), DynamicReportV2InExpLoadingModule (copy), DynamicReportV2InExpErrorModule (copy), InlineSurveyModule (copy), InlineEventTypeModule (copy), InlineSurveyPresetModule (copy), AbuseReportErrorBoundaryModule (copy), AbuseReportContentInExpModule (copy), FFlagAbuseReportVoiceMute (copy)
	local PreselectedPlayer = p1.preselectedPlayer
	local UseMemoResult = ReactModule.useMemo(function(): string
		return (tostring(game.GameId))
	end, {})
	local UseIsVoiceChatReportableResult = UseIsVoiceChatReportableFunction(p1.voiceChatServiceManager)
	local IsIsInAppBugReportAvailable = p1.isInAppBugReportAvailable == true
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: p1 (copy), GetIsInExpSceneSelectionAvailableModule (upval)
		return p1.isReportTabVisible and GetIsInExpSceneSelectionAvailableModule()
	end, { p1.isReportTabVisible })
	local UseMemoResult2 = ReactModule.useMemo(function()
		-- upvalues: UseMemoResult (copy), UseIsVoiceChatReportableResult (copy), UseMemoResult1 (copy), FFlagAbuseReportListTabsV6Module (upval), IsIsInAppBugReportAvailable (copy), PreselectedPlayer (copy)
		local Data = {
			experienceTargetId = UseMemoResult,
			isVoiceChatReportable = UseIsVoiceChatReportableResult,
			isSceneSelectionAvailable = UseMemoResult1
		}
		
		if FFlagAbuseReportListTabsV6Module and IsIsInAppBugReportAvailable then
			Data.isInAppBugReportAvailable = true
		end
		if PreselectedPlayer then
			Data.preselectedAbuserId = tostring(PreselectedPlayer.UserId)
			Data.preselectedAbuserDisplayName = PreselectedPlayer.DisplayName
			Data.preselectedAbuserUsername = PreselectedPlayer.Name
		end
		return Data
	end, {
		UseMemoResult,
		PreselectedPlayer,
		UseIsVoiceChatReportableResult,
		UseMemoResult1,
		IsIsInAppBugReportAvailable
	})
	local UseDynamicInExpConfigResult = UseDynamicInExpConfigFunction(p1.isReportTabVisible, UseMemoResult2)
	local Config = UseDynamicInExpConfigResult.config
	local HasError = UseDynamicInExpConfigResult.hasError
	local SetHasErrorFunction = UseDynamicInExpConfigResult.setHasError
	local AbuseVector = UseDynamicInExpConfigResult.abuseVector
	local UseStateResult, UseStateResult2 = ReactModule.useState(nil)
	local IsViewportDisplaySizeMatch = GuiService.ViewportDisplaySize == Enum.DisplaySize.Small
	local IsLandscape: boolean = UseDeviceOrientationFunction() == "Landscape" or not IsViewportDisplaySizeMatch
	local NoHasError: boolean = p1.isReportTabVisible and (Config == nil and not HasError)
	local UseInExpConfigLoadingSkeletonResult = if FFlagAbuseReportInExpShowConfigLoadingSkeletonModule then UseInExpConfigLoadingSkeletonFunction(p1.isReportTabVisible, NoHasError) else false
	local UseMemoResult3 = ReactModule.useMemo(function()
		-- upvalues: GetUsersModule (upval), p1 (copy)
		local Data = { users = { type = "listItem", fetch = GetUsersModule } }
		
		if p1.inExpChatMessagesLoader then
			Data.inExpChatMessages = p1.inExpChatMessagesLoader
		end
		if p1.inExpVoiceUsersLoader then
			Data.voiceUsers = p1.inExpVoiceUsersLoader
		end
		return Data
	end, { p1.inExpChatMessagesLoader, p1.inExpVoiceUsersLoader })
	local UseRefResult = ReactModule.useRef(DateTime.now().UnixTimestampMillis)
	ReactModule.useEffect(function()
		-- upvalues: p1 (copy), UseRefResult (copy)
		if p1.isReportTabVisible then
			UseRefResult.current = DateTime.now().UnixTimestampMillis
		end
	end, { p1.isReportTabVisible })
	
	if FFlagAbuseReportInExpPlayerListV3 then
		ReactModule.useEffect(function()
			-- upvalues: RecentlyLeftSignalsModule (upval)
			RecentlyLeftSignalsModule.init()
		end, {})
	end
	local UseRefResult1 = if FFlagAbuseReportListTabsV6Module then ReactModule.useRef(false) else nil
	local OpenInAppBugReport = if FFlagAbuseReportListTabsV6Module then p1.openInAppBugReport else nil
	local UseMemoResult4 = if FFlagAbuseReportListTabsV6Module then ReactModule.useMemo(function()
		-- upvalues: OpenInAppBugReport (copy), UseRefResult1 (copy)
		return if OpenInAppBugReport then function()
			-- upvalues: UseRefResult1 (upval), OpenInAppBugReport (upval)
			if UseRefResult1 then
				UseRefResult1.current = true
			end
			OpenInAppBugReport()
		end else nil
	end, { OpenInAppBugReport }) else nil
	ReactModule.useEffect(function()
		-- upvalues: p1 (copy), UseStateResult2 (copy), FFlagAbuseReportListTabsV6Module (upval), UseRefResult1 (copy)
		if not p1.isReportTabVisible then
			UseStateResult2(nil)
			
			if FFlagAbuseReportListTabsV6Module and UseRefResult1 then
				UseRefResult1.current = false
			end
		end
	end, { p1.isReportTabVisible, UseStateResult2 })
	local Data = {
		voiceChatServiceManager = p1.voiceChatServiceManager,
		inExpChatMessagesLoader = p1.inExpChatMessagesLoader,
		menuOpenTimeRef = UseRefResult,
		reportAnythingSnapshotRef = p1.reportAnythingSnapshotRef,
		openInAppBugReport = UseMemoResult4
	}
	local v1 = nil
	local v2 = nil
	
	if FFlagAbuseReportSubmissionTargetV4 then
		v2 = UseInExpClientActionHandlersFunction(Data)
	else
		v1 = UseInExpCustomSubmitFunction(Data)
	end
	local v3 = nil
	local UseStateResult2_1 = nil
	local UseResult = nil
	local UseResult1 = nil
	
	if FFlagInlineSurveyOnInExpReportModule then
		v3, UseStateResult2_1 = ReactModule.useState(false)
		local OnReportFinishFunction = p1.onReportFinish
		UseResult = ReactModule.useCallback(function(p2)
			-- upvalues: FFlagAbuseReportListTabsV6Module (upval), UseRefResult1 (copy), UseStateResult2_1 (ref), OnReportFinishFunction (copy)
			local Current = FFlagAbuseReportListTabsV6Module and (UseRefResult1 ~= nil and UseRefResult1.current)
			
			if FFlagAbuseReportListTabsV6Module and UseRefResult1 then
				UseRefResult1.current = false
			end
			if p2.didSubmit and not Current and UseStateResult2_1 then
				UseStateResult2_1(true)
			end
			if OnReportFinishFunction then
				OnReportFinishFunction(p2)
			end
		end, { OnReportFinishFunction, UseStateResult2_1 })
		UseResult1 = ReactModule.useCallback(function()
			-- upvalues: UseStateResult2_1 (ref)
			if UseStateResult2_1 then
				UseStateResult2_1(false)
			end
		end, { UseStateResult2_1 })
	end
	local UseResult2 = ReactModule.useCallback(function()
		-- upvalues: SetHasErrorFunction (copy)
		SetHasErrorFunction(true)
	end, { SetHasErrorFunction })
	local UseResult3 = ReactModule.useCallback(function(p2)
		-- upvalues: SendBoundaryErrorTelemetryModule (upval), AbuseVector (copy), UseMemoResult (copy), SetHasErrorFunction (copy)
		warn("AbuseReportErrorBoundary (in-exp) caught:", p2)
		SendBoundaryErrorTelemetryModule(p2, { abuse_vector = AbuseVector, target_id = UseMemoResult })
		SetHasErrorFunction(true)
	end, { AbuseVector, UseMemoResult, SetHasErrorFunction })
	local UseMemoResult5 = ReactModule.useMemo(function()
		-- upvalues: UseStateResult (copy), UseStateResult2 (copy)
		return {
			pendingInlineAlert = UseStateResult,
			setInlineAlert = UseStateResult2
		}
	end, { UseStateResult, UseStateResult2 })
	
	if UseInExpConfigLoadingSkeletonResult then
		return ReactModule.createElement(DynamicReportV2InExpLoadingModule, { shouldUseOverlaidControls = IsLandscape })
	elseif p1.isReportTabVisible and HasError then
		return ReactModule.createElement(DynamicReportV2InExpErrorModule, nil)
	else
		local Element = if FFlagInlineSurveyOnInExpReportModule and v3 then ReactModule.createElement(InlineSurveyModule, {
			eventType = InlineEventTypeModule.InExperienceReportButtonClicked,
			preset = InlineSurveyPresetModule.ModalInviteToModalSurvey,
			onClose = UseResult1
		}) else nil
		local Element1 = if p1.isReportTabVisible and Config and not HasError then ReactModule.createElement(AbuseReportErrorBoundaryModule, { onError = UseResult3 }, {
			AbuseReportContentInExp = ReactModule.createElement(AbuseReportContentInExpModule, {
				rawConfig = Config,
				abuseVector = AbuseVector,
				targetId = UseMemoResult,
				onClose = p1.onClose,
				onCustomSubmit = if FFlagAbuseReportSubmissionTargetV4 then nil else v1,
				clientActionHandlers = if FFlagAbuseReportSubmissionTargetV4 then v2 else nil,
				onFinish = if FFlagInlineSurveyOnInExpReportModule then UseResult else p1.onReportFinish,
				onResolveError = UseResult2,
				shouldUseOverlaidControls = IsLandscape,
				loaders = UseMemoResult3,
				attemptTrigger = if PreselectedPlayer then "onOpen" else "onFirstAction",
				inlineAlertController = UseMemoResult5,
				voiceChatServiceManager = if FFlagAbuseReportInExpPlayerListV3 or FFlagAbuseReportVoiceMute then p1.voiceChatServiceManager else nil
			})
		}) else nil
		
		if not FFlagInlineSurveyOnInExpReportModule then
			return Element1
		elseif Element1 == nil and Element == nil then
			return nil
		else
			return ReactModule.createElement(ReactModule.Fragment, nil, { Content = Element1, Survey = Element })
		end
	end
end)