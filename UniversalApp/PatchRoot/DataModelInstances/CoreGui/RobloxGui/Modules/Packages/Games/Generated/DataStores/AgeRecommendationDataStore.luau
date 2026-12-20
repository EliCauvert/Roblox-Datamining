local Games = script:FindFirstAncestor("Games")
local Parent = Games.Parent
local GamesRequestsModule = require(Games.Generated.GamesRequests)

local function _(p1, p2)
	return if type(p1) == "table" then p1[p2] else nil
end

local _ = function(p1)
	return if type(p1) == "string" then p1 else nil
end

local _ = function(p1)
	return if type(p1) == "number" then p1 else nil
end

local function toRecord(Record)
	local DisplayName = if type(Record) == "table" then Record.displayName else nil
	local DisplayName1 = if type(DisplayName) == "string" then DisplayName else nil
	local DisplayNameWithHeaderShort = if type(Record) == "table" then Record.displayNameWithHeaderShort else nil
	local DisplayNameWithHeaderShort1 = if type(DisplayNameWithHeaderShort) == "string" then DisplayNameWithHeaderShort else nil
	local IgrsRating = if type(Record) == "table" then Record.igrsRating else nil
	local IgrsRating1 = if type(IgrsRating) == "string" then IgrsRating else nil
	local IgrsRatingDisplayMessage = if type(Record) == "table" then Record.igrsRatingDisplayMessage else nil
	local IgrsRatingDisplayMessage1 = if type(IgrsRatingDisplayMessage) == "string" then IgrsRatingDisplayMessage else nil
	local MinimumAgeDisplay = if type(Record) == "table" then Record.minimumAgeDisplay else nil
	local MinimumAgeDisplay1 = if type(MinimumAgeDisplay) == "string" then MinimumAgeDisplay else nil
	local ContentMaturity = if type(Record) == "table" then Record.contentMaturity else nil
	local ContentMaturity1 = if type(ContentMaturity) == "string" then ContentMaturity else nil
	local MinimumAge = if type(Record) == "table" then Record.minimumAge else nil
	
	return {
		displayName = DisplayName1,
		displayNameWithHeaderShort = DisplayNameWithHeaderShort1,
		igrsRating = IgrsRating1,
		igrsRatingDisplayMessage = IgrsRatingDisplayMessage1,
		minimumAgeDisplay = MinimumAgeDisplay1,
		contentMaturity = ContentMaturity1,
		minimumAge = if type(MinimumAge) == "number" then MinimumAge else nil
	}
end

local function passBody(p1)
	return p1
end

return require(Parent.Data.hostScopedEntityStore)({
	name = "Games.AgeRecommendation",
	resolver = {
		canMultiGet = false,
		queueProcessDelaySec = 1,
		shouldReplaceItems = true,
		logError = function(p1)
			-- upvalues: Parent (copy)
			local DiscoveryEventErrorAnalyticsModule = require(Parent.DiscoveryAnalytics.Telemetry.DiscoveryEventErrorAnalytics)
			
			if type(p1) == "table" then
				local ErrorType = p1.errorType
				local ErrorMessage = p1.errorMessage
				
				if type(ErrorType) == "string" and type(ErrorMessage) == "string" then
					DiscoveryEventErrorAnalyticsModule.reportError(ErrorType, ErrorMessage, p1.customFields)
					
					return
				end
			else
				DiscoveryEventErrorAnalyticsModule.reportError("FetchAgeRecommendationError", (tostring(p1)))
			end
		end
	},
	fetchData = function(UniverseId)
		-- upvalues: GamesRequestsModule (copy), passBody (copy), toRecord (copy)
		return (GamesRequestsModule.GetAgeRecommendation({ universeId = UniverseId }, passBody):andThen(function(Result)
			-- upvalues: UniverseId (copy), GamesRequestsModule (upval), toRecord (upval)
			if not Result then
				error({
					errorType = "FetchAgeRecommendationResponseError",
					errorMessage = "Missing response body",
					customFields = { universeId = UniverseId }
				})
			end
			local CheckGetAgeRecommendationResult, CheckGetAgeRecommendationResult2 = GamesRequestsModule.checkGetAgeRecommendation(Result)
			
			if not CheckGetAgeRecommendationResult then
				error({
					errorType = "FetchAgeRecommendationResponseInvalidInterface",
					errorMessage = CheckGetAgeRecommendationResult2 or "",
					customFields = { universeId = UniverseId }
				})
			end
			local AgeRecommendationDetails = if type(Result) == "table" then Result.ageRecommendationDetails else nil
			local Summary = if type(AgeRecommendationDetails) == "table" then AgeRecommendationDetails.summary else nil
			
			return (toRecord(if type(Summary) == "table" then Summary.ageRecommendation else nil))
		end))
	end
})