local HttpService = game:GetService("HttpService")
local MomentsCommon = script:FindFirstAncestor("MomentsCommon")
local FunnelEventNamesModule = require(MomentsCommon.Analytics.FunnelEventNames)
local FFlagMomentsAvatarTelemetryParity = require(MomentsCommon.Parent.SharedFlags).FFlagMomentsAvatarTelemetryParity
local Guids = {}
local v1 = nil

return {
	startSession = function(CreationFlow)
		-- upvalues: FFlagMomentsAvatarTelemetryParity (copy), FunnelEventNamesModule (copy), v1 (ref), HttpService (copy), Guids (copy)
		if FFlagMomentsAvatarTelemetryParity and CreationFlow == FunnelEventNamesModule.FunnelTypes.CreationFlow then
			v1 = nil
		end
		local Guid = HttpService:GenerateGUID()
		Guids[CreationFlow] = Guid
		
		return Guid
	end,
	getSessionId = function(p1)
		-- upvalues: Guids (copy)
		return Guids[p1]
	end,
	getCreationEditSessionId = function()
		-- upvalues: FFlagMomentsAvatarTelemetryParity (copy), v1 (ref), FunnelEventNamesModule (copy), Guids (copy)
		return if FFlagMomentsAvatarTelemetryParity and v1 ~= nil then v1 else Guids[FunnelEventNamesModule.FunnelTypes.CreationFlow]
	end,
	endSession = function(CreationFlow, p1): boolean
		-- upvalues: FFlagMomentsAvatarTelemetryParity (copy), FunnelEventNamesModule (copy), v1 (ref), Guids (copy)
		if FFlagMomentsAvatarTelemetryParity and CreationFlow == FunnelEventNamesModule.FunnelTypes.CreationFlow then
			v1 = if p1 then Guids[CreationFlow] else nil
		end
		if Guids[CreationFlow] then
			Guids[CreationFlow] = nil
			
			return true
		else
			return false
		end
	end
}