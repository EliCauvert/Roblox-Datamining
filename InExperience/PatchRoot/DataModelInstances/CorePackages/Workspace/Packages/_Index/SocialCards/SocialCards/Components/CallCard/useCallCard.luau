-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.7ms ]]

local Parent = script:FindFirstAncestor("SocialCards").Parent
local ReactModule = require(Parent.React)
local RealtimeDeliveryModule = require(Parent.RealtimeDelivery)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local CallCardStatusModule = require(script.Parent.CallCardStatus)
local GetCallCardModule = require(script.Parent.getCallCard)
local _ = require(script.Parent.mapCallCard)
local ParseCallCardModule = require(script.Parent.parseCallCard)
local FFlagFriendsCallingDebugTraceLuaModule = require(Parent.FriendsCalling.FFlagFriendsCallingDebugTraceLua)
local GetFriendsCallingStoreModule = require(Parent.FriendsCalling.GetFriendsCallingStore)
local LogFriendsCallingTelemetryModule = require(Parent.FriendsCalling.logFriendsCallingTelemetry)
local FriendsCallingTelemetryEventModule = require(Parent.FriendsCalling.FriendsCallingTelemetryEvent)
local FriendsCallingTelemetryEventTypeModule = require(Parent.FriendsCalling.FriendsCallingTelemetryEventType)
local FriendsCallingTelemetrySurfaceModule = require(Parent.FriendsCalling.FriendsCallingTelemetrySurface)
local UseSignalStateFunction = SignalsReactModule.useSignalState
local Set = {
	[CallCardStatusModule.Answered] = true,
	[CallCardStatusModule.Declined] = true,
	[CallCardStatusModule.Cancelled] = true,
	[CallCardStatusModule.Missed] = true
}
local FriendsCallingPhase = Enum.FriendsCallingPhase
local Map = {
	[FriendsCallingPhase.Ringing] = CallCardStatusModule.Ringing,
	[FriendsCallingPhase.Active] = CallCardStatusModule.Ongoing,
	[FriendsCallingPhase.Ended] = CallCardStatusModule.Ended
}

local function sameSnapshot(p1, p2): boolean
	return if p1 == nil or p2 == nil then p1 == p2 else p1.callId == p2.callId and (p1.status == p2.status and p1.otherCallId == p2.otherCallId) and p1.initiatorUserId == p2.initiatorUserId
end

return function(p1)
	-- upvalues: ReactModule (copy), SignalsModule (copy), GetFriendsCallingStoreModule (copy), Map (copy), sameSnapshot (copy), UseSignalStateFunction (copy), Set (copy), GetCallCardModule (copy), FFlagFriendsCallingDebugTraceLuaModule (copy), LogFriendsCallingTelemetryModule (copy), FriendsCallingTelemetrySurfaceModule (copy), FriendsCallingTelemetryEventModule (copy), FriendsCallingTelemetryEventTypeModule (copy), ParseCallCardModule (copy), RealtimeDeliveryModule (copy)
	local CallId = p1.callId
	local UseStateResult, UseStateResult2 = ReactModule.useState(nil)
	local UseRefResult = ReactModule.useRef(0)
	local UseRefResult1 = ReactModule.useRef(nil)
	local UseStateResult1 = if UseStateResult == nil or UseStateResult.callId ~= CallId then p1 else UseStateResult
	local UseRefResult2 = ReactModule.useRef(UseStateResult1)
	UseRefResult2.current = UseStateResult1
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: SignalsModule (upval), GetFriendsCallingStoreModule (upval), CallId (copy), Map (upval), sameSnapshot (upval)
		return SignalsModule.createComputed(function(p2)
			-- upvalues: GetFriendsCallingStoreModule (upval), CallId (upval), Map (upval)
			local v1 = nil
			local CallId1 = nil
			
			for _, Value in GetFriendsCallingStoreModule(p2).getCalls(p2) do
				if Value.callId == CallId then
					v1 = Value
				elseif Value.callId ~= "" and CallId1 == nil then
					CallId1 = Value.callId
				end
			end
			return {
				callId = CallId,
				status = if v1 == nil then nil else Map[v1.phase],
				otherCallId = CallId1,
				initiatorUserId = if v1 == nil then nil else v1.initiatorUserId
			}
		end, sameSnapshot)
	end, { CallId })
	local UseSignalStateResult = UseSignalStateFunction(UseMemoResult)
	local UseSignalStateResult1 = if UseSignalStateResult.callId == CallId then UseSignalStateResult else nil
	local Status = if UseSignalStateResult1 == nil then nil else UseSignalStateResult1.status
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseMemoResult (copy), Set (upval), UseRefResult2 (copy), UseRefResult (copy), GetCallCardModule (upval), CallId (copy), FFlagFriendsCallingDebugTraceLuaModule (upval), LogFriendsCallingTelemetryModule (upval), FriendsCallingTelemetrySurfaceModule (upval), FriendsCallingTelemetryEventModule (upval), FriendsCallingTelemetryEventTypeModule (upval), ParseCallCardModule (upval), p1 (copy), UseStateResult2 (copy)
		if UseMemoResult(false).status == nil and not Set[UseRefResult2.current.status] then
			UseRefResult.current += 1
			local Current = UseRefResult.current
			GetCallCardModule(CallId, function(p2)
				-- upvalues: Current (copy), UseRefResult (upval), FFlagFriendsCallingDebugTraceLuaModule (upval), LogFriendsCallingTelemetryModule (upval), FriendsCallingTelemetrySurfaceModule (upval), FriendsCallingTelemetryEventModule (upval), FriendsCallingTelemetryEventTypeModule (upval), CallId (upval), ParseCallCardModule (upval), p1 (upval), UseStateResult2 (upval)
				if Current == UseRefResult.current then
					local ApplyCallCardRefreshResult = ParseCallCardModule.applyCallCardRefresh(p1, p2)
					
					if FFlagFriendsCallingDebugTraceLuaModule then
						LogFriendsCallingTelemetryModule(FriendsCallingTelemetrySurfaceModule.CallCard, FriendsCallingTelemetryEventModule.CallCardRefreshed, FriendsCallingTelemetryEventTypeModule.CheckPoint, CallId, { status = ApplyCallCardRefreshResult.status })
					end
					UseStateResult2(ApplyCallCardRefreshResult)
				elseif FFlagFriendsCallingDebugTraceLuaModule then
					LogFriendsCallingTelemetryModule(FriendsCallingTelemetrySurfaceModule.CallCard, FriendsCallingTelemetryEventModule.CallCardRefreshStale, FriendsCallingTelemetryEventTypeModule.CheckPoint, CallId)
				end
			end)
		end
	end, { CallId, UseMemoResult, p1 })
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult (copy)
		return function()
			-- upvalues: UseRefResult (upval)
			UseRefResult.current += 1
		end
	end, {})
	ReactModule.useEffect(function()
		-- upvalues: Status (copy), CallId (copy), UseRefResult1 (copy), UseResult (copy)
		local CallId1 = if Status == nil then nil else CallId
		
		if UseRefResult1.current == CallId and CallId1 == nil then
			UseResult()
		end
		UseRefResult1.current = CallId1
	end, { CallId, Status, UseResult })
	RealtimeDeliveryModule.useRealtimeNamespace("CallV2", function(List)
		-- upvalues: CallId (copy), UseResult (copy)
		if typeof(List) ~= "table" then return end
		for _, Value in ipairs(List) do
			if typeof(Value) == "table" and Value.type == "CallCardUpdated" and Value.callId == CallId then
				UseResult()
				break
			end
		end
	end, { CallId, UseResult })
	RealtimeDeliveryModule.useRealtimeConnectionStateChanged("CallV2", function(ConnectionState, p2)
		-- upvalues: UseResult (copy)
		if ConnectionState == Enum.ConnectionState.Connected and p2 then
			UseResult()
		end
	end, { UseResult })
	local OtherCallId = if UseSignalStateResult1 == nil then nil else UseSignalStateResult1.otherCallId
	local InitiatorUserId = if UseSignalStateResult1 == nil then nil else UseSignalStateResult1.initiatorUserId
	local LocalPlayer = game:GetService("Players").LocalPlayer
	local IsInitiator = if InitiatorUserId == nil or InitiatorUserId == 0 or LocalPlayer == nil then UseStateResult1.isInitiator else LocalPlayer.UserId == InitiatorUserId
	
	if Status == nil then
		local Enabled1 = false
		local v1 = nil
		
		if not FFlagFriendsCallingDebugTraceLuaModule then
			return UseStateResult1, OtherCallId, Enabled1, v1, nil
		elseif UseStateResult == nil or UseStateResult.callId ~= CallId then
			return UseStateResult1, OtherCallId, Enabled1, v1, "message"
		else
			return UseStateResult1, OtherCallId, Enabled1, v1, "refresh"
		end
	else
		local Data = {
			durationSeconds = nil,
			callId = UseStateResult1.callId,
			isInitiator = IsInitiator,
			status = Status,
			enableJoin = UseStateResult1.enableJoin
		}
		local Enabled = true
		local Status1 = if FFlagFriendsCallingDebugTraceLuaModule then Status else nil
		
		if FFlagFriendsCallingDebugTraceLuaModule then
			return Data, OtherCallId, Enabled, Status1, "live"
		else
			return Data, OtherCallId, Enabled, Status1, nil
		end
	end
end