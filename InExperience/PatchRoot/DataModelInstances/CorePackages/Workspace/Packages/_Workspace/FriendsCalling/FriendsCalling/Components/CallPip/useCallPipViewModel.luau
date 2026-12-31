local FriendsCalling = script:FindFirstAncestor("FriendsCalling")
local Parent = FriendsCalling.Parent
local CryoModule = require(Parent.Cryo)
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local UserProfileStore = require(Parent.UserProfiles.Stores).UserProfileStore
local _ = require(FriendsCalling.Components.CallParticipant.CallParticipantCard)
local FFlagFriendsCallingCallReportModule = require(FriendsCalling.Flags.FFlagFriendsCallingCallReport)
local FFlagFriendsCallingDebugTraceLuaModule = require(FriendsCalling.Flags.FFlagFriendsCallingDebugTraceLua)
local GetFriendsCallingStoreModule = require(FriendsCalling.Stores.GetFriendsCallingStore)
local LogFriendsCallingTelemetryModule = require(FriendsCalling.Telemetry.logFriendsCallingTelemetry)
local FriendsCallingTelemetryEventModule = require(FriendsCalling.Enums.FriendsCallingTelemetryEvent)
local FriendsCallingTelemetryEventTypeModule = require(FriendsCalling.Enums.FriendsCallingTelemetryEventType)
local FriendsCallingTelemetrySurfaceModule = require(FriendsCalling.Enums.FriendsCallingTelemetrySurface)
local LoggerModule = require(FriendsCalling.Logger)
local GetLocalUserIdModule = require(FriendsCalling.Utils.getLocalUserId)
local FriendsCallingParticipantStatus = Enum.FriendsCallingParticipantStatus
local FriendsCallingPhase = Enum.FriendsCallingPhase
local UseSignalStateFunction = SignalsReactModule.useSignalState

local function _(p1): boolean
	-- upvalues: FriendsCallingParticipantStatus (copy)
	return p1.status == FriendsCallingParticipantStatus.Ringing
end

local function toCard(p1, Card, p2)
	-- upvalues: FriendsCallingParticipantStatus (copy), FriendsCallingPhase (copy), FFlagFriendsCallingCallReportModule (copy)
	local IsStatusMatch = Card.status == FriendsCallingParticipantStatus.Invited
	local IsPhaseMatch = p1.phase == FriendsCallingPhase.Ringing
	
	return {
		userId = Card.userId,
		name = p2[tostring(Card.userId)] or "",
		statusText = if IsPhaseMatch then "Ringing" else nil,
		isMuted = Card.status == FriendsCallingParticipantStatus.Muted,
		isSpeaking = Card.isSpeaking,
		isDimmed = IsPhaseMatch or IsStatusMatch,
		showStatusAnimation = IsPhaseMatch,
		canReport = if FFlagFriendsCallingCallReportModule then not IsPhaseMatch and (Card.status == FriendsCallingParticipantStatus.Joined or Card.status == FriendsCallingParticipantStatus.Muted) else nil
	}
end

local function toCards(p1, p2)
	-- upvalues: GetLocalUserIdModule (copy), toCard (copy), FriendsCallingParticipantStatus (copy)
	local LocalUserIdModule = GetLocalUserIdModule()
	local List = {}
	local List1 = {}
	
	for _, participant in p1.participants do
		if participant.userId ~= LocalUserIdModule then
			local Card = toCard(p1, participant, p2)
			
			if participant.status == FriendsCallingParticipantStatus.Ringing then
				table.insert(List, Card)
			else
				table.insert(List1, Card)
			end
		end
	end
	for _, value in List1 do
		table.insert(List, value)
	end
	return List
end

local _ = function(p3)
	-- upvalues: GetLocalUserIdModule (copy)
	local LocalUserIdModule = GetLocalUserIdModule()
	
	for _, participant in p3.participants do
		if participant.userId == LocalUserIdModule then
			return participant
		end
	end
	return nil
end

return function(p4)
	-- upvalues: GetFriendsCallingStoreModule (copy), UseSignalStateFunction (copy), CryoModule (copy), ReactModule (copy), UserProfileStore (copy), SignalsModule (copy), FriendsCallingPhase (copy), LoggerModule (copy), FFlagFriendsCallingDebugTraceLuaModule (copy), LogFriendsCallingTelemetryModule (copy), FriendsCallingTelemetrySurfaceModule (copy), FriendsCallingTelemetryEventModule (copy), FriendsCallingTelemetryEventTypeModule (copy), toCards (copy), GetLocalUserIdModule (copy)
	local FriendsCallingStoreModule = GetFriendsCallingStoreModule(false)
	local UseSignalStateResult = UseSignalStateFunction(FriendsCallingStoreModule.getIsExpanded)
	local MapResult = CryoModule.List.map(p4.participants, function(p5): string
		return (tostring(p5.userId))
	end)
	local UseSignalStateResult1 = UseSignalStateFunction((ReactModule.useMemo(function()
		-- upvalues: UserProfileStore (upval), MapResult (copy), SignalsModule (upval)
		local NamesByUserIds = UserProfileStore.get().fetchNamesByUserIds(MapResult)
		
		return SignalsModule.createComputed(function(p5)
			-- upvalues: NamesByUserIds (copy)
			local CombinedNames = {}
			
			for _, entry in NamesByUserIds(p5).data do
				CombinedNames[entry.userId] = entry.names.getCombinedName(p5)
			end
			return CombinedNames
		end)
	end, { (table.concat(MapResult, ",")) })))
	local IsPhaseMatch = p4.phase == FriendsCallingPhase.Active
	local UseStateResult, UseStateResult2 = ReactModule.useState(function()
		-- upvalues: IsPhaseMatch (copy)
		return if IsPhaseMatch then os.clock() else nil
	end)
	
	if IsPhaseMatch and UseStateResult == nil then
		UseStateResult2(os.clock())
	end
	local UseStateResult1 = if IsPhaseMatch then UseStateResult else nil
	local CallId = p4.callId
	local Name = p4.phase.Name
	ReactModule.useEffect(function()
		-- upvalues: LoggerModule (upval), CallId (copy), Name (copy), UseStateResult1 (copy)
		LoggerModule:debug("{} - pip applied: callId={}, phase={}, connectedAt={}", script.Name, CallId, Name, (tostring(UseStateResult1)))
	end, { CallId, UseStateResult1, Name })
	local Expand = FriendsCallingStoreModule.expand
	local Collapse = FriendsCallingStoreModule.collapse
	
	if FFlagFriendsCallingDebugTraceLuaModule then
		ReactModule.useEffect(function()
			-- upvalues: LogFriendsCallingTelemetryModule (upval), FriendsCallingTelemetrySurfaceModule (upval), FriendsCallingTelemetryEventModule (upval), FriendsCallingTelemetryEventTypeModule (upval), CallId (copy), UseSignalStateResult (copy)
			LogFriendsCallingTelemetryModule(FriendsCallingTelemetrySurfaceModule.CallPip, FriendsCallingTelemetryEventModule.PipExpandedChanged, FriendsCallingTelemetryEventTypeModule.CheckPoint, CallId, { isExpanded = UseSignalStateResult })
		end, { CallId, UseSignalStateResult })
		ReactModule.useEffect(function()
			-- upvalues: UseStateResult1 (copy), LogFriendsCallingTelemetryModule (upval), FriendsCallingTelemetrySurfaceModule (upval), FriendsCallingTelemetryEventModule (upval), FriendsCallingTelemetryEventTypeModule (upval), CallId (copy)
			if UseStateResult1 ~= nil then
				LogFriendsCallingTelemetryModule(FriendsCallingTelemetrySurfaceModule.CallPip, FriendsCallingTelemetryEventModule.PipConnected, FriendsCallingTelemetryEventTypeModule.CheckPoint, CallId, { connectedAt = UseStateResult1 })
				
				return
			end
		end, { CallId, UseStateResult1 })
		Expand = ReactModule.useCallback(function()
			-- upvalues: LogFriendsCallingTelemetryModule (upval), FriendsCallingTelemetrySurfaceModule (upval), FriendsCallingTelemetryEventModule (upval), FriendsCallingTelemetryEventTypeModule (upval), CallId (copy), FriendsCallingStoreModule (copy)
			LogFriendsCallingTelemetryModule(FriendsCallingTelemetrySurfaceModule.CallPip, FriendsCallingTelemetryEventModule.UserExpandPip, FriendsCallingTelemetryEventTypeModule.UserAction, CallId)
			FriendsCallingStoreModule.expand()
		end, { CallId, FriendsCallingStoreModule.expand })
		Collapse = ReactModule.useCallback(function()
			-- upvalues: LogFriendsCallingTelemetryModule (upval), FriendsCallingTelemetrySurfaceModule (upval), FriendsCallingTelemetryEventModule (upval), FriendsCallingTelemetryEventTypeModule (upval), CallId (copy), FriendsCallingStoreModule (copy)
			LogFriendsCallingTelemetryModule(FriendsCallingTelemetrySurfaceModule.CallPip, FriendsCallingTelemetryEventModule.UserCollapsePip, FriendsCallingTelemetryEventTypeModule.UserAction, CallId)
			FriendsCallingStoreModule.collapse()
		end, { CallId, FriendsCallingStoreModule.collapse })
	end
	local config = {
		isExpanded = UseSignalStateResult,
		onExpand = Expand,
		onCollapse = Collapse,
		connectedAt = UseStateResult1,
		isRinging = p4.phase == FriendsCallingPhase.Ringing,
		participants = toCards(p4, UseSignalStateResult1)
	}
	local LocalUserIdModule = GetLocalUserIdModule()
	local SelfParticipant = nil
	
	for _, participant in p4.participants do
		if participant.userId == LocalUserIdModule then
			SelfParticipant = participant
			break
		end
	end
	config.selfParticipant = SelfParticipant
	
	return config
end