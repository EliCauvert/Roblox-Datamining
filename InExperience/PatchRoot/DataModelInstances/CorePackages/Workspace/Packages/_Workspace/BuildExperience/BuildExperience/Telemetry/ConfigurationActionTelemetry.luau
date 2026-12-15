local SendBuildExperienceEventModule = require(script:FindFirstAncestor("BuildExperience").Telemetry.sendBuildExperienceEvent)

local function _(Action, p1, List)
	local config = {
		action = Action,
		context = if p1 == nil then "unknown" else p1,
		isInExperience = if game.GameId == 0 then "false" else "true"
	}
	
	if List ~= nil then
		for i, value in List do
			config[i] = value
		end
	end
	return config
end

return {
	Action = {
		AcceptSuggestedRating = "accept_suggested_rating",
		ArchiveGame = "archive_game",
		AudienceChange = "audience_change",
		ExperienceDetailsSave = "experience_details_save",
		Publish = "publish",
		Share = "share",
		UpdateRating = "update_rating",
		VersionDetailsSave = "version_details_save"
	},
	Context = {
		AudienceBanner = "audience_banner",
		GamesList = "games_list",
		PublishFooter = "publish_footer",
		PublishSnackbar = "publish_snackbar",
		Settings = "settings",
		SuggestedRatingCard = "suggested_rating_card"
	},
	FailureReason = {
		AccountTooNew = "account_too_new",
		AudienceNotPublic = "audience_not_public",
		ContentUnrated = "content_unrated",
		Forbidden = "forbidden",
		RatingRequired = "rating_required",
		RequestFailed = "request_failed",
		Stale = "stale"
	},
	Stage = {
		RefreshEligibility = "refresh_eligibility",
		RefreshSummary = "refresh_summary",
		SaveAndPublish = "save_and_publish",
		SetAudience = "set_audience"
	},
	getChangedFields = function(p2, p3): string
		return if p2 and p3 then "title,description" elseif p2 then "title" else "description"
	end,
	getIsInExperience = function(): string
		return if game.GameId == 0 then "false" else "true"
	end,
	sendClick = function(Action, p2, p3, List)
		-- upvalues: SendBuildExperienceEventModule (copy)
		local v1 = "CONFIGURATION_ACTION_CLICK"
		local config = {
			action = Action,
			context = if p3 == nil then "unknown" else p3,
			isInExperience = if game.GameId == 0 then "false" else "true"
		}
		
		if List ~= nil then
			for i, value in List do
				config[i] = value
			end
		end
		SendBuildExperienceEventModule(v1, p2, config)
	end,
	sendSuccess = function(Action, p4, p5, List)
		-- upvalues: SendBuildExperienceEventModule (copy)
		local v2 = "CONFIGURATION_ACTION_SUCCESS"
		local config = {
			action = Action,
			context = if p5 == nil then "unknown" else p5,
			isInExperience = if game.GameId == 0 then "false" else "true"
		}
		
		if List ~= nil then
			for i, value in List do
				config[i] = value
			end
		end
		SendBuildExperienceEventModule(v2, p4, config)
	end,
	sendFailure = function(Action, p6, p7, p8, List)
		-- upvalues: SendBuildExperienceEventModule (copy)
		local config = {
			action = Action,
			context = if p8 == nil then "unknown" else p8,
			isInExperience = if game.GameId == 0 then "false" else "true"
		}
		
		if List ~= nil then
			for i, value in List do
				config[i] = value
			end
		end
		config.reason = p7.reason
		local Stage = p7.stage
		
		if Stage ~= nil then
			config.stage = Stage
		end
		local Error = if type(p7.error) == "table" then p7.error else nil
		local Number = if Error == nil then nil else tonumber(Error.responseCode)
		local Response = if Error == nil or type(Error.response) ~= "table" then nil else Error.response
		local Number1 = if Response == nil then nil else tonumber(Response.statusCode)
		
		if Number ~= nil then
			config.errorCode = tostring(Number)
		end
		if Number1 ~= nil then
			config.httpStatus = tostring(Number1)
		end
		SendBuildExperienceEventModule("CONFIGURATION_ACTION_FAILURE", p6, config)
	end
}