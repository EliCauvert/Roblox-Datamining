local FriendsCalling = script:FindFirstAncestor("FriendsCalling")
local Parent = FriendsCalling.Parent
local FriendsCallingService = game:GetService("FriendsCallingService")
local FloatingWindowModule = require(Parent.FloatingWindow)
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local ResponsiveModule = require(Parent.Responsive)
local RobloxAppEnumsModule = require(Parent.RobloxAppEnums)
local RobloxAppHooksModule = require(Parent.RobloxAppHooks)
local FriendsCallingExternalContextModule = require(FriendsCalling.Contexts.FriendsCallingExternalContext)
local FFlagFriendsCallingCallReportModule = require(FriendsCalling.Flags.FFlagFriendsCallingCallReport)
local FFlagFriendsCallingCallVolumeSliderFollowsEngineModule = require(FriendsCalling.Flags.FFlagFriendsCallingCallVolumeSliderFollowsEngine)
local FFlagFriendsCallingDebugTraceLuaModule = require(FriendsCalling.Flags.FFlagFriendsCallingDebugTraceLua)
local GetFriendsCallingStoreModule = require(FriendsCalling.Stores.GetFriendsCallingStore)
local LogFriendsCallingTelemetryModule = require(FriendsCalling.Telemetry.logFriendsCallingTelemetry)
local FriendsCallingTelemetryEventModule = require(FriendsCalling.Enums.FriendsCallingTelemetryEvent)
local FriendsCallingTelemetryEventTypeModule = require(FriendsCalling.Enums.FriendsCallingTelemetryEventType)
local FriendsCallingTelemetrySurfaceModule = require(FriendsCalling.Enums.FriendsCallingTelemetrySurface)
local PassInputThroughModule = require(FriendsCalling.Utils.passInputThrough)
local CollapsedCallOverlayModule = require(script.Parent.CollapsedCallOverlay)
local ExpandedCallOverlayModule = require(script.Parent.ExpandedCallOverlay)
local ResolveCardLayoutModule = require(script.Parent.resolveCardLayout)
local UseCallPipViewModelModule = require(script.Parent.useCallPipViewModel)
local DeviceOrientationMode = RobloxAppEnumsModule.DeviceOrientationMode
local FriendsCallingParticipantStatus = Enum.FriendsCallingParticipantStatus
local UseDeviceInsetsFunction = ResponsiveModule.useDeviceInsets
local UseDeviceOrientationFunction = RobloxAppHooksModule.useDeviceOrientation
local UseTokensFunction = FoundationModule.Hooks.useTokens
local _UDim2 = UDim2.fromOffset(120, 160)
local _UDim2_1 = UDim2.fromOffset(44, 120)

local function renderStashedContent(Left, Ref, VisiblePixels)
	-- upvalues: _UDim2_1 (copy), ReactModule (copy), FoundationModule (copy), FloatingWindowModule (copy), PassInputThroughModule (copy)
	local OffsetDelta = _UDim2_1.X.Offset - VisiblePixels
	
	return ReactModule.createElement(FoundationModule.View, {
		tag = "size-full col align-x-center align-y-center radius-large clip bg-surface-200 stroke-standard stroke-default",
		testId = "friends-calling-pip-stashed",
		ref = Ref
	}, {
		Padding = ReactModule.createElement("UIPadding", {
			PaddingLeft = UDim.new(0, if Left == FloatingWindowModule.Edge.Left then OffsetDelta else 0),
			PaddingRight = UDim.new(0, if Left == FloatingWindowModule.Edge.Right then OffsetDelta else 0)
		}),
		Icon = ReactModule.createElement(FoundationModule.Icon, {
			name = if Left == FloatingWindowModule.Edge.Left then FoundationModule.Enums.IconName.ChevronLargeRight else FoundationModule.Enums.IconName.ChevronLargeLeft,
			ref = PassInputThroughModule,
			size = FoundationModule.Enums.IconSize.XLarge
		})
	})
end

local function _(Muted)
	-- upvalues: FriendsCallingService (copy)
	FriendsCallingService:SetMuted(Muted)
end

local function toggleConversationAudio(p1)
	-- upvalues: FFlagFriendsCallingCallVolumeSliderFollowsEngineModule (copy), GetFriendsCallingStoreModule (copy), FriendsCallingService (copy)
	if FFlagFriendsCallingCallVolumeSliderFollowsEngineModule then
		GetFriendsCallingStoreModule(false).setVolume(if p1 then 0 else 0.5)
		
		return
	else
		FriendsCallingService:SetVolume(if p1 then 0 else 0.5)
	end
end

return function(p1)
	-- upvalues: UseCallPipViewModelModule (copy), UseTokensFunction (copy), UseDeviceInsetsFunction (copy), UseDeviceOrientationFunction (copy), DeviceOrientationMode (copy), ReactModule (copy), FFlagFriendsCallingDebugTraceLuaModule (copy), LogFriendsCallingTelemetryModule (copy), FriendsCallingTelemetrySurfaceModule (copy), FriendsCallingTelemetryEventModule (copy), FriendsCallingTelemetryEventTypeModule (copy), FriendsCallingService (copy), FriendsCallingExternalContextModule (copy), FFlagFriendsCallingCallReportModule (copy), FriendsCallingParticipantStatus (copy), GetFriendsCallingStoreModule (copy), toggleConversationAudio (copy), FFlagFriendsCallingCallVolumeSliderFollowsEngineModule (copy), FloatingWindowModule (copy), ResolveCardLayoutModule (copy), ExpandedCallOverlayModule (copy), CollapsedCallOverlayModule (copy), renderStashedContent (copy), _UDim2_1 (copy), _UDim2 (copy)
	local Host = p1.host
	local UseCallPipViewModelModuleResult = UseCallPipViewModelModule(p1.call)
	local IsExpanded = UseCallPipViewModelModuleResult.isExpanded
	local IsRinging = UseCallPipViewModelModuleResult.isRinging
	local Participants = UseCallPipViewModelModuleResult.participants
	local UseTokensResult = UseTokensFunction()
	local UseDeviceInsetsResult = UseDeviceInsetsFunction()
	local IsNotUseDeviceOrientationResultMatch = UseDeviceOrientationFunction() ~= DeviceOrientationMode.Landscape
	local UseStateResult, UseStateResult2 = ReactModule.useState(nil)
	local UseResult = ReactModule.useCallback(function(p2)
		-- upvalues: UseStateResult2 (copy)
		UseStateResult2(p2)
	end, {})
	local CallId = p1.call.callId
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: FFlagFriendsCallingDebugTraceLuaModule (upval), LogFriendsCallingTelemetryModule (upval), FriendsCallingTelemetrySurfaceModule (upval), FriendsCallingTelemetryEventModule (upval), FriendsCallingTelemetryEventTypeModule (upval), CallId (copy), FriendsCallingService (upval)
		if FFlagFriendsCallingDebugTraceLuaModule then
			LogFriendsCallingTelemetryModule(FriendsCallingTelemetrySurfaceModule.CallPip, FriendsCallingTelemetryEventModule.UserEndCall, FriendsCallingTelemetryEventTypeModule.UserAction, CallId, { reason = "LuaEndAction" })
		end
		FriendsCallingService:EndCall(CallId, "LuaEndAction")
	end, { CallId })
	local UseFriendsCallingExternalResult = FriendsCallingExternalContextModule.useFriendsCallingExternal()
	local TryMuteExperienceVoiceFunction = UseFriendsCallingExternalResult.tryMuteExperienceVoice
	local OnOpenChatFunction = UseFriendsCallingExternalResult.onOpenChat
	local ConversationId = p1.call.conversationId
	local UseResult2 = ReactModule.useCallback(function()
		-- upvalues: OnOpenChatFunction (copy), ConversationId (copy), UseCallPipViewModelModuleResult (copy)
		if OnOpenChatFunction ~= nil and ConversationId ~= "" then
			UseCallPipViewModelModuleResult.onCollapse()
			OnOpenChatFunction(ConversationId)
			
			return
		end
	end, {
		ConversationId,
		OnOpenChatFunction,
		UseCallPipViewModelModuleResult.onCollapse
	})
	local OnOpenCallReport = if FFlagFriendsCallingCallReportModule then UseFriendsCallingExternalResult.onOpenCallReport else nil
	local UseResult3 = if FFlagFriendsCallingCallReportModule then ReactModule.useCallback(function(p2)
		-- upvalues: OnOpenCallReport (copy), CallId (copy)
		if OnOpenCallReport ~= nil then
			OnOpenCallReport({
				targetId = tostring(p2),
				voiceChannelId = `call_{CallId}`,
				openedAtMs = tostring(DateTime.now().UnixTimestampMillis)
			})
			
			return
		end
	end, { CallId, OnOpenCallReport }) else nil
	local Status = if UseCallPipViewModelModuleResult.selfParticipant then UseCallPipViewModelModuleResult.selfParticipant.status else nil
	ReactModule.useEffect(function()
		-- upvalues: Status (copy), FriendsCallingParticipantStatus (upval), FFlagFriendsCallingDebugTraceLuaModule (upval), LogFriendsCallingTelemetryModule (upval), FriendsCallingTelemetrySurfaceModule (upval), FriendsCallingTelemetryEventModule (upval), FriendsCallingTelemetryEventTypeModule (upval), CallId (copy), TryMuteExperienceVoiceFunction (copy)
		if Status == FriendsCallingParticipantStatus.Joined then
			if FFlagFriendsCallingDebugTraceLuaModule then
				LogFriendsCallingTelemetryModule(FriendsCallingTelemetrySurfaceModule.CallPip, FriendsCallingTelemetryEventModule.AutoMuteExperienceVoice, FriendsCallingTelemetryEventTypeModule.CheckPoint, CallId)
			end
			TryMuteExperienceVoiceFunction(false)
		end
	end, if FFlagFriendsCallingDebugTraceLuaModule then { CallId, Status, TryMuteExperienceVoiceFunction } else { Status, TryMuteExperienceVoiceFunction })
	local UseResult4 = ReactModule.useCallback(function(Muted)
		-- upvalues: FFlagFriendsCallingDebugTraceLuaModule (upval), LogFriendsCallingTelemetryModule (upval), FriendsCallingTelemetrySurfaceModule (upval), FriendsCallingTelemetryEventModule (upval), FriendsCallingTelemetryEventTypeModule (upval), CallId (copy), TryMuteExperienceVoiceFunction (copy), GetFriendsCallingStoreModule (upval), FriendsCallingService (upval)
		if FFlagFriendsCallingDebugTraceLuaModule then
			LogFriendsCallingTelemetryModule(FriendsCallingTelemetrySurfaceModule.CallPip, FriendsCallingTelemetryEventModule.UserSetMuted, FriendsCallingTelemetryEventTypeModule.UserAction, CallId, { muted = Muted })
		end
		if not Muted then
			TryMuteExperienceVoiceFunction(true)
			
			if GetFriendsCallingStoreModule(false).getCallId(false) ~= CallId then
				if FFlagFriendsCallingDebugTraceLuaModule then
					LogFriendsCallingTelemetryModule(FriendsCallingTelemetrySurfaceModule.CallPip, FriendsCallingTelemetryEventModule.UnmuteAbortedCallChanged, FriendsCallingTelemetryEventTypeModule.Error, CallId)
				end
				return
			end
		end
		FriendsCallingService:SetMuted(Muted)
	end, { CallId, TryMuteExperienceVoiceFunction })
	local UseResult5 = if FFlagFriendsCallingDebugTraceLuaModule then ReactModule.useCallback(function(Muted)
		-- upvalues: LogFriendsCallingTelemetryModule (upval), FriendsCallingTelemetrySurfaceModule (upval), FriendsCallingTelemetryEventModule (upval), FriendsCallingTelemetryEventTypeModule (upval), CallId (copy), FFlagFriendsCallingCallVolumeSliderFollowsEngineModule (upval), GetFriendsCallingStoreModule (upval), FriendsCallingService (upval)
		LogFriendsCallingTelemetryModule(FriendsCallingTelemetrySurfaceModule.CallPip, FriendsCallingTelemetryEventModule.UserSetVolume, FriendsCallingTelemetryEventTypeModule.UserAction, CallId, { muted = Muted, volume = if Muted then 0 else 0.5 })
		
		if FFlagFriendsCallingCallVolumeSliderFollowsEngineModule then
			GetFriendsCallingStoreModule(false).setVolume(if Muted then 0 else 0.5)
			
			return
		else
			FriendsCallingService:SetVolume(if Muted then 0 else 0.5)
		end
	end, { CallId }) else toggleConversationAudio
	local Volume = p1.call.volume
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(nil)
	local UseResult6 = ReactModule.useCallback(function(p2)
		-- upvalues: UseStateResult2_1 (copy), FloatingWindowModule (upval)
		UseStateResult2_1(if p2.kind == FloatingWindowModule.PlacementKind.Stashed then p2.edge else nil)
	end, {})
	local UseResult7 = UseResult6
	
	if FFlagFriendsCallingDebugTraceLuaModule then
		UseResult7 = ReactModule.useCallback(function(p2)
			-- upvalues: UseResult6 (copy), FloatingWindowModule (upval), LogFriendsCallingTelemetryModule (upval), FriendsCallingTelemetrySurfaceModule (upval), FriendsCallingTelemetryEventModule (upval), FriendsCallingTelemetryEventTypeModule (upval), CallId (copy)
			UseResult6(p2)
			local config = { kind = tostring(p2.kind) }
			
			if p2.kind == FloatingWindowModule.PlacementKind.Stashed then
				config.edge = tostring(p2.edge)
			elseif p2.kind == FloatingWindowModule.PlacementKind.CornerDocked then
				config.corner = tostring(p2.corner)
			end
			LogFriendsCallingTelemetryModule(FriendsCallingTelemetrySurfaceModule.CallPip, FriendsCallingTelemetryEventModule.PipPlacementChanged, FriendsCallingTelemetryEventTypeModule.CheckPoint, CallId, config)
		end, { CallId, UseResult6 })
		local UseRefResult = ReactModule.useRef(false)
		ReactModule.useEffect(function()
			-- upvalues: UseRefResult (copy), UseStateResult1 (copy), LogFriendsCallingTelemetryModule (upval), FriendsCallingTelemetrySurfaceModule (upval), FriendsCallingTelemetryEventModule (upval), FriendsCallingTelemetryEventTypeModule (upval), CallId (copy)
			if UseRefResult.current or UseStateResult1 ~= nil then
				UseRefResult.current = true
				LogFriendsCallingTelemetryModule(FriendsCallingTelemetrySurfaceModule.CallPip, FriendsCallingTelemetryEventModule.PipStashed, FriendsCallingTelemetryEventTypeModule.CheckPoint, CallId, {
					edge = if UseStateResult1 == nil then "none" else tostring(UseStateResult1)
				})
				
				return
			end
		end, { CallId, UseStateResult1 })
	end
	local ResolveCardLayoutModuleResult = ResolveCardLayoutModule({
		deviceBounds = UseDeviceInsetsResult,
		topStaysOpen = Host.isInExperience,
		isPortrait = IsNotUseDeviceOrientationResultMatch,
		edgeMargin = UseTokensResult.Padding.Medium
	})
	local StashOptions = ResolveCardLayoutModuleResult.collapsed.stashOptions
	local Element = if IsExpanded then ReactModule.createElement(ExpandedCallOverlayModule, {
		connectedAt = UseCallPipViewModelModuleResult.connectedAt,
		hasRoundedCorners = ResolveCardLayoutModuleResult.expanded.hasRoundedCorners,
		isRinging = IsRinging,
		onCollapse = UseCallPipViewModelModuleResult.onCollapse,
		onDragInputTarget = UseResult,
		onEndCall = UseResult1,
		onOpenChat = if ConversationId == "" or OnOpenChatFunction == nil then nil else UseResult2,
		onReport = if FFlagFriendsCallingCallReportModule and (OnOpenCallReport ~= nil and UseResult3 ~= nil and CallId ~= "") then UseResult3 else nil,
		onToggleConversationAudio = UseResult5,
		onToggleMicrophone = UseResult4,
		participants = Participants,
		selfParticipant = UseCallPipViewModelModuleResult.selfParticipant,
		callVolume = Volume,
		topPadding = ResolveCardLayoutModuleResult.expanded.topPadding
	}) else ReactModule.createElement(CollapsedCallOverlayModule, {
		isRinging = IsRinging,
		onDragInputTarget = UseResult,
		onToggleConversationAudio = UseResult5,
		onToggleMicrophone = UseResult4,
		participant = Participants[1],
		selfParticipant = UseCallPipViewModelModuleResult.selfParticipant,
		callVolume = Volume
	})
	
	return ReactModule.createElement(FloatingWindowModule.Window, {
		testId = "friends-calling-pip",
		behavior = FloatingWindowModule.Behaviors.CornerDock,
		boundsInsets = if IsExpanded then ResolveCardLayoutModuleResult.expanded.boundsInsets else ResolveCardLayoutModuleResult.collapsed.boundsInsets,
		children = if UseStateResult1 == nil then Element else renderStashedContent(UseStateResult1, UseResult, StashOptions.visiblePixels),
		displayOrder = Host.displayOrder,
		dragInputTarget = UseStateResult,
		dragThreshold = if UseStateResult1 == nil then nil else 10,
		draggable = not (IsExpanded and IsNotUseDeviceOrientationResultMatch),
		enableStash = not IsExpanded,
		initialCenter = UDim2.fromScale(0.85, 0.2),
		onActivated = if IsExpanded then nil else UseCallPipViewModelModuleResult.onExpand,
		onPlacementChanged = UseResult7,
		screenInsets = Enum.ScreenInsets.None,
		size = if UseStateResult1 == nil then if IsExpanded then ResolveCardLayoutModuleResult.expanded.size else _UDim2 else _UDim2_1,
		stashOptions = StashOptions
	})
end