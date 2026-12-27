local ShouldShowVoiceDebugRoleViewsModule = require(script.Parent.Parent.ShouldShowVoiceDebugRoleViews)
local VoiceDebugFieldMetaModule = require(script.Parent.VoiceDebugFieldMeta)
local VoiceDebugRoleConstantsModule = require(script.Parent.VoiceDebugRoleConstants)
local QualityRating = VoiceDebugRoleConstantsModule.QualityRating
local CandidatePath = VoiceDebugRoleConstantsModule.CandidatePath
local config = { incomingLossPercent = true, outgoingLossPercent = true }

local function _(p1, p2)
	-- upvalues: config (copy), VoiceDebugRoleConstantsModule (copy), VoiceDebugFieldMetaModule (copy)
	return if config[p1] and type(p2) == "number" and VoiceDebugRoleConstantsModule.POOR_LOSS_PERCENT <= p2 then "error" else VoiceDebugFieldMetaModule.getFieldSeverity(p1, p2)
end

return {
	rateConnectionQuality = function(p1)
		-- upvalues: ShouldShowVoiceDebugRoleViewsModule (copy), VoiceDebugRoleConstantsModule (copy), config (copy), VoiceDebugFieldMetaModule (copy), QualityRating (copy)
		if not ShouldShowVoiceDebugRoleViewsModule() then
			return nil
		end
		local config1 = {
			rttMs = p1.rttMs,
			incomingLossPercent = p1.incomingLossPercent,
			incomingJitterMs = p1.incomingJitterMs,
			outgoingLossPercent = p1.outgoingLossPercent,
			outgoingJitterMs = p1.outgoingJitterMs
		}
		local Flag = false
		local Flag1 = false
		
		for _, qUALITYFIELDKEY in VoiceDebugRoleConstantsModule.QUALITY_FIELD_KEYS do
			local Entry = config1[qUALITYFIELDKEY]
			local Error = if config[qUALITYFIELDKEY] and type(Entry) == "number" and VoiceDebugRoleConstantsModule.POOR_LOSS_PERCENT <= Entry then "error" else VoiceDebugFieldMetaModule.getFieldSeverity(qUALITYFIELDKEY, Entry)
			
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
		
		for _, value in { p2, p3 } do
			local ICECONNECTIONSTATEMAPPINGEntry = value and VoiceDebugRoleConstantsModule.ICE_CONNECTION_STATE_MAPPING[value]
			
			if ICECONNECTIONSTATEMAPPINGEntry and (v1 == nil or VoiceDebugRoleConstantsModule.CONNECTION_STATE_RANK[v1] < VoiceDebugRoleConstantsModule.CONNECTION_STATE_RANK[ICECONNECTIONSTATEMAPPINGEntry]) then
				v1 = ICECONNECTIONSTATEMAPPINGEntry
			end
		end
		return v1
	end,
	candidatePathFromPair = function(RELAYCANDIDATETYPE, RELAYCANDIDATETYPE1)
		-- upvalues: ShouldShowVoiceDebugRoleViewsModule (copy), VoiceDebugRoleConstantsModule (copy), CandidatePath (copy)
		if ShouldShowVoiceDebugRoleViewsModule() then
			local IsNotRELAYCANDIDATETYPEMatch: boolean = RELAYCANDIDATETYPE ~= nil and RELAYCANDIDATETYPE ~= ""
			local IsNotRELAYCANDIDATETYPEMatch1: boolean = RELAYCANDIDATETYPE1 ~= nil and RELAYCANDIDATETYPE1 ~= ""
			
			return if IsNotRELAYCANDIDATETYPEMatch or IsNotRELAYCANDIDATETYPEMatch1 then if RELAYCANDIDATETYPE == VoiceDebugRoleConstantsModule.RELAY_CANDIDATE_TYPE or RELAYCANDIDATETYPE1 == VoiceDebugRoleConstantsModule.RELAY_CANDIDATE_TYPE then CandidatePath.Relayed elseif IsNotRELAYCANDIDATETYPEMatch and IsNotRELAYCANDIDATETYPEMatch1 then CandidatePath.Direct else nil else nil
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
		
		for _, value in List do
			local TimestampSeconds = value.timestampSeconds
			
			if type(TimestampSeconds) == "number" then
				if v2 == nil or v2 < TimestampSeconds then
					v2 = TimestampSeconds
				end
				if v3 == nil or TimestampSeconds < v3 then
					v3 = TimestampSeconds
				end
			end
		end
		local P9 = p4 or v2
		local Count = 0
		local Count1 = 0
		
		for _, value1 in List do
			if value1.operationType == OperationType then
				Count += 1
				local TimestampSeconds = value1.timestampSeconds
				
				if P9 ~= nil and type(TimestampSeconds) == "number" and P9 - VoiceDebugRoleConstantsModule.OPERATION_RATE_WINDOW_SECONDS <= TimestampSeconds then
					Count1 += 1
				end
			end
		end
		return {
			count = Count,
			perMinute = Count1 / ((if P9 == nil or v3 == nil then VoiceDebugRoleConstantsModule.OPERATION_RATE_WINDOW_SECONDS else math.clamp(P9 - v3, VoiceDebugRoleConstantsModule.SECONDS_PER_MINUTE, VoiceDebugRoleConstantsModule.OPERATION_RATE_WINDOW_SECONDS)) / VoiceDebugRoleConstantsModule.SECONDS_PER_MINUTE)
		}
	end
}