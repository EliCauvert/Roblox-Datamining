-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local ExperienceService = game:GetService("ExperienceService")
local Parent = script.Parent
local Parent1 = Parent.Parent
local _ = require(Parent.GameProtocolTypes)
local RatingClaimTelemetryModule = require(Parent.RatingClaimTelemetry)
local FFlagGameJoinRatingContextParams = require(Parent1.SharedFlags).FFlagGameJoinRatingContextParams

return {
	LaunchExperience = function(_, ReportResult, Source, Callback)
		-- upvalues: FFlagGameJoinRatingContextParams (copy), RatingClaimTelemetryModule (copy), ExperienceService (copy)
		if FFlagGameJoinRatingContextParams then
			local ReportResult1 = RatingClaimTelemetryModule.report(ReportResult, Source)
			ReportResult = ReportResult1
			
			if type(ReportResult1.universeId) == "string" then
				local Copy = table.clone(ReportResult1)
				Copy.universeId = tonumber(ReportResult1.universeId)
				ReportResult = Copy
			end
		end
		if Source == nil then
			if Callback == nil then
				ExperienceService:LaunchExperience(ReportResult)
			else
				ExperienceService:LaunchExperienceFromSourceWithCallback(ReportResult, "", Callback)
			end
		elseif Callback == nil then
			ExperienceService:LaunchExperienceFromSource(ReportResult, Source)
		else
			ExperienceService:LaunchExperienceFromSourceWithCallback(ReportResult, Source, Callback)
		end
	end,
	RegisterForExperienceJoin = function(_, Callback)
		-- upvalues: ExperienceService (copy)
		return (ExperienceService:RegisterForExperienceJoin(Callback))
	end,
	RegisterForExperienceLeave = function(_, Callback)
		-- upvalues: ExperienceService (copy)
		return (ExperienceService:RegisterForExperienceLeave(Callback))
	end,
	LeaveExperienceWithReason = function(_, Reason)
		-- upvalues: ExperienceService (copy)
		if game:GetEngineFeature("ExperienceLeaveReasonEnabled") then
			ExperienceService:LeaveExperienceWithReason(Reason)
		end
	end,
	ConsumePendingExperienceLeaveWithReason = function(_)
		-- upvalues: ExperienceService (copy)
		if game:GetEngineFeature("ExperienceLeaveReasonEnabled") then
			return ExperienceService:ConsumePendingExperienceLeaveWithReason()
		else
			return nil
		end
	end,
	GetPendingJoinAttempt = function(_)
		-- upvalues: ExperienceService (copy)
		return ExperienceService:GetPendingJoinAttempt()
	end,
	OnNewJoinAttempt = function(_)
		-- upvalues: ExperienceService (copy)
		return ExperienceService.OnNewJoinAttempt
	end
}