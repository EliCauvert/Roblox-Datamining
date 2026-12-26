-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.5ms ]]

local ShouldShowVoiceDebugRoleViewsModule = require(script.Parent.Parent.ShouldShowVoiceDebugRoleViews)
local VoiceDebugFieldMetaModule = require(script.Parent.VoiceDebugFieldMeta)
local VoiceDebugRoleConstantsModule = require(script.Parent.VoiceDebugRoleConstants)
local QualityRating = VoiceDebugRoleConstantsModule.QualityRating
local CandidatePath = VoiceDebugRoleConstantsModule.CandidatePath
local Set = { incomingLossPercent = true, outgoingLossPercent = true }

local function severityForQuality(p1, p2)
	-- upvalues: Set (copy), VoiceDebugRoleConstantsModule (copy), VoiceDebugFieldMetaModule (copy)
	if Set[p1] and type(p2) == "number" and VoiceDebugRoleConstantsModule.POOR_LOSS_PERCENT <= p2 then
		return "error"
	else
		return VoiceDebugFieldMetaModule.getFieldSeverity(p1, p2)
	end
end

return {
	rateConnectionQuality = function(p1)
		-- upvalues: ShouldShowVoiceDebugRoleViewsModule (copy), VoiceDebugRoleConstantsModule (copy), Set (copy), VoiceDebugFieldMetaModule (copy), QualityRating (copy)
		if not ShouldShowVoiceDebugRoleViewsModule() then
			return nil
		end
		local Data = {
			rttMs = p1.rttMs,
			incomingLossPercent = p1.incomingLossPercent,
			incomingJitterMs = p1.incomingJitterMs,
			outgoingLossPercent = p1.outgoingLossPercent,
			outgoingJitterMs = p1.outgoingJitterMs
		}
		local Flag = false
		local Flag1 = false
		
		for _, QualityFieldKey in VoiceDebugRoleConstantsModule.QUALITY_FIELD_KEYS do
			local Entry = Data[QualityFieldKey]
			local Error = if Set[QualityFieldKey] and type(Entry) == "number" and VoiceDebugRoleConstantsModule.POOR_LOSS_PERCENT <= Entry then "error" else VoiceDebugFieldMetaModule.getFieldSeverity(QualityFieldKey, Entry)
			
			if Error == "error" then
				return QualityRating.Poor
			end
			if Error == "warn" then
				Flag1 = true
			end
			if Error ~= nil then
				Flag = true
			end
		end
		return if Flag1 then QualityRating.Fair elseif Flag then QualityRating.Good else nil
	end,
	connectionStateFromIce = function(p2, p3)
		-- upvalues: ShouldShowVoiceDebugRoleViewsModule (copy), VoiceDebugRoleConstantsModule (copy)
		if not ShouldShowVoiceDebugRoleViewsModule() then
			return nil
		end
		local v1 = nil
		
		for _, Value in { p2, p3 } do
			local IceConnectionStateMappingEntry = Value and VoiceDebugRoleConstantsModule.ICE_CONNECTION_STATE_MAPPING[Value]
			
			if IceConnectionStateMappingEntry and (v1 == nil or VoiceDebugRoleConstantsModule.CONNECTION_STATE_RANK[v1] < VoiceDebugRoleConstantsModule.CONNECTION_STATE_RANK[IceConnectionStateMappingEntry]) then
				v1 = IceConnectionStateMappingEntry
			end
		end
		return v1
	end,
	candidatePathFromPair = function(RelayCandidateType, RelayCandidateType1)
		-- upvalues: ShouldShowVoiceDebugRoleViewsModule (copy), VoiceDebugRoleConstantsModule (copy), CandidatePath (copy)
		if ShouldShowVoiceDebugRoleViewsModule() then
			local IsNotRelayCandidateTypeMatch: boolean = RelayCandidateType ~= nil and RelayCandidateType ~= ""
			local IsNotRelayCandidateTypeMatch1: boolean = RelayCandidateType1 ~= nil and RelayCandidateType1 ~= ""
			
			return if IsNotRelayCandidateTypeMatch or IsNotRelayCandidateTypeMatch1 then if RelayCandidateType == VoiceDebugRoleConstantsModule.RELAY_CANDIDATE_TYPE or RelayCandidateType1 == VoiceDebugRoleConstantsModule.RELAY_CANDIDATE_TYPE then CandidatePath.Relayed elseif IsNotRelayCandidateTypeMatch and IsNotRelayCandidateTypeMatch1 then CandidatePath.Direct else nil else nil
		else
			return nil
		end
	end,
	summarizeOperations = function(List, OperationType, p4)
		-- upvalues: ShouldShowVoiceDebugRoleViewsModule (copy), VoiceDebugRoleConstantsModule (copy)
		if not ShouldShowVoiceDebugRoleViewsModule() then
			return { count = 0, perMinute = 0 }
		end
		local v2 = nil
		local v3 = nil
		
		for _, Value in List do
			local TimestampSeconds = Value.timestampSeconds
			
			if type(TimestampSeconds) == "number" then
				if v2 == nil or v2 < TimestampSeconds then
					v2 = TimestampSeconds
				end
				if v3 == nil or TimestampSeconds < v3 then
					v3 = TimestampSeconds
				end
			end
		end
		local p5 = p4 or v2
		local Count = 0
		local Count1 = 0
		
		for _, Value1 in List do
			if Value1.operationType == OperationType then
				Count += 1
				local TimestampSeconds = Value1.timestampSeconds
				
				if p5 ~= nil and type(TimestampSeconds) == "number" and p5 - VoiceDebugRoleConstantsModule.OPERATION_RATE_WINDOW_SECONDS <= TimestampSeconds then
					Count1 += 1
				end
			end
		end
		return {
			count = Count,
			perMinute = Count1 / ((if p5 == nil or v3 == nil then VoiceDebugRoleConstantsModule.OPERATION_RATE_WINDOW_SECONDS else math.clamp(p5 - v3, VoiceDebugRoleConstantsModule.SECONDS_PER_MINUTE, VoiceDebugRoleConstantsModule.OPERATION_RATE_WINDOW_SECONDS)) / VoiceDebugRoleConstantsModule.SECONDS_PER_MINUTE)
		}
	end
}