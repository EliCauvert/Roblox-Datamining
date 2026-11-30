local ExperienceService = game:GetService("ExperienceService")
local Parent = script.Parent
local _ = require(Parent.GameProtocolTypes)
local FFlagGameJoinRatingContextParams = require(Parent.Parent.SharedFlags).FFlagGameJoinRatingContextParams

return {
	LaunchExperience = function(_, p1, Source, Callback)
		-- upvalues: FFlagGameJoinRatingContextParams (copy), ExperienceService (copy)
		if FFlagGameJoinRatingContextParams then
			local Tbl = p1
			
			if type(Tbl.universeId) == "string" then
				local Copy = table.clone(Tbl)
				Copy.universeId = tonumber(Tbl.universeId)
				p1 = Copy
			end
		end
		if Source == nil then
			if Callback == nil then
				ExperienceService:LaunchExperience(p1)
				
				return
			else
				ExperienceService:LaunchExperienceFromSourceWithCallback(p1, "", Callback)
				
				return
			end
		elseif Callback == nil then
			ExperienceService:LaunchExperienceFromSource(p1, Source)
			
			return
		else
			ExperienceService:LaunchExperienceFromSourceWithCallback(p1, Source, Callback)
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
		return if game:GetEngineFeature("ExperienceLeaveReasonEnabled") then ExperienceService:ConsumePendingExperienceLeaveWithReason() else nil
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