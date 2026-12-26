-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.6ms ]]

local Config = {
	ice = "ICE",
	sdp = "SDP",
	ssrc = "SSRC",
	acs = "ACS",
	rtc = "RTC"
}
local Segments = { "State", "Operation", "Event" }

local function stripTrailingSuffix(Text: string): string
	-- upvalues: Segments (copy)
	local A = nil
	for _, Segment in Segments do
		A = #Text - #Segment
		
		if A > 0 and Text:sub(A + 1) == Segment then
			return Text:sub(1, A)
		end
	end
	return Text
end

local function splitPascalCase(Text: string)
	local T = {}
	local Text1 = ""
	
	for i = 1, #Text do
		local Segment = Text:sub(i, i)
		local Segment1: string = Text:sub(i + 1, i + 1)
		Text1 ..= Segment
		local HasU = Segment:match("%u") ~= nil
		local HasU1 = Segment1:match("%u") ~= nil
		
		if HasU or not HasU1 then
			if HasU and HasU1 and Text:sub(i + 2, i + 2):match("%l") then
				T[#T + 1] = Text1
				Text1 = ""
			end
		else
			T[#T + 1] = Text1
			Text1 = ""
		end
	end
	if Text1 ~= "" then
		T[#T + 1] = Text1
	end
	return T
end

local function canonicalizeWord(Text: string) --[[ Line: 48 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: Config (copy)
	return Config[Text:lower()] or Text
end

local function humanizeName(p1): string
	-- upvalues: splitPascalCase (copy), stripTrailingSuffix (copy), Config (copy), canonicalizeWord (copy)
	local SplitPascalCaseResult = splitPascalCase(stripTrailingSuffix(p1))
	
	for i, Value in SplitPascalCaseResult do
		SplitPascalCaseResult[i] = canonicalizeWord(Value)
	end
	return table.concat(SplitPascalCaseResult, " ")
end

local ClientConfig = {
	ClientJoinOperation = "Join",
	ClientLeaveOperation = "Leave",
	ClientPublishOperation = "Publish",
	ClientSubscribeOperation = "Subscribe",
	ClientMuteUnmuteOperation = "Mute/Unmute",
	ClientPeerLocalMuteUnmuteOperation = "Peer Local Mute/Unmute",
	ClientPeerRemoteMuteUnmuteOperation = "Peer Remote Mute/Unmute",
	ClientCullingOperation = "Culling",
	ClientICETrickleOperation = "ICE Trickle",
	ClientTurnAuthOperation = "TURN Auth",
	ClientSubscriberAudioQualityOperation = "Subscriber Audio Quality",
	ClientVoiceRtcStatsOperation = "Voice RTC Stats",
	ClientVoiceRtcStatsMonitorOperation = "Voice RTC Stats Monitor",
	ClientVoiceWebrtcConnectionChangesOperation = "WebRTC Connection Changes",
	ClientRebootOperation = "Reboot",
	ClientContextParsingOperation = "Context Parsing",
	ConnectOperation = "Connect"
}
local EventNameLabels = {
	ClientRetryJoin = "Client Retry Join",
	ClientRetryJoinWithConfig = "Client Retry Join With Config",
	VoiceChatplayerMuteStatusChangedEvent = "Player Mute Status Changed",
	SubscribeStateChange = "Subscribe State Change",
	PublishStateChange = "Publish State Change",
	JoinedVoice = "Joined Voice",
	JoinedVoiceV2 = "Joined Voice V2",
	PublishingHandshakeAcked = "Publishing Handshake Acked",
	PublishingHandshakeCompleted = "Publishing Handshake Completed",
	PublishingHandshakeInitiated = "Publishing Handshake Initiated",
	PublishingHandshakeInitiatedWithBothSdp = "Publishing Handshake Initiated (Both SDP)",
	PublishingHandshakeAckedWithBothSdp = "Publishing Handshake Acked (Both SDP)",
	PublishingHandshakeInitiatedWithCompressedSdp = "Publishing Handshake Initiated (Compressed SDP)",
	PublishingHandshakeAckedWithCompressedSdp = "Publishing Handshake Acked (Compressed SDP)",
	UpdateTurnAuthInfoRequest = "Update TURN Auth Info Request",
	ACSCleanup = "ACS Cleanup",
	ReJoinedVoice = "Rejoined Voice",
	ReJoinedVoiceV2 = "Rejoined Voice V2",
	UserTurnAuth = "User TURN Auth",
	UserTurnAuthV2 = "User TURN Auth V2",
	FetchUserTurnAuthOperationFailed = "Fetch User TURN Auth Failed",
	RelayCandidatesGathered = "Relay Candidates Gathered",
	VoiceChatClientVoiceCapability = "Client Voice Capability",
	VoiceChatClientVoiceCapabilityWithConfig = "Client Voice Capability (With Config)",
	VoiceChatPlayerMuteStateChangedClientToServer = "Player Mute State Changed (Client to Server)",
	VoiceChatPlayerMuteStateChangedServerToClient = "Player Mute State Changed (Server to Client)",
	VoiceChatSampleTaggedEventClientToServer = "Sample Tagged Event (Client to Server)",
	VoiceChatSampleTaggedEventServerToClient = "Sample Tagged Event (Server to Client)",
	VoiceSetupFailed = "Voice Setup Failed",
	SubscriptionReset = "Subscription Reset",
	SsrcUserIdMappingUpdate = "SSRC/User ID Mapping Update",
	ClientStreamSwitchAck = "Client Stream Switch Ack",
	SubscriptionHandshakeInitiated = "Subscription Handshake Initiated",
	SubscriptionHandshakeAcked = "Subscription Handshake Acked",
	SubscriptionHandshakeInitiatedWithBothSdp = "Subscription Handshake Initiated (Both SDP)",
	SubscriptionHandshakeAckedWithBothSdp = "Subscription Handshake Acked (Both SDP)",
	SubscriptionHandshakeInitiatedWithCompressedSdp = "Subscription Handshake Initiated (Compressed SDP)",
	SubscriptionHandshakeAckedWithCompressedSdp = "Subscription Handshake Acked (Compressed SDP)",
	SubscriptionHandshakeCompleted = "Subscription Handshake Completed",
	VoiceChatSubscriptionInitialBatchEmpty = "Subscription Initial Batch Empty",
	SubscriptionFeedStarted = "Subscription Feed Started",
	VoiceMigration = "Voice Migration",
	SubscriberAudioQualitySample = "Subscriber Audio Quality Sample"
}

return {
	operationTypeLabels = ClientConfig,
	eventNameLabels = EventNameLabels,
	humanizeName = humanizeName,
	labelForOperationType = function(p2)
		-- upvalues: ClientConfig (copy), humanizeName (copy)
		return ClientConfig[p2] or humanizeName(p2)
	end,
	labelForEventName = function(p2)
		-- upvalues: EventNameLabels (copy), humanizeName (copy)
		return EventNameLabels[p2] or humanizeName(p2)
	end
}