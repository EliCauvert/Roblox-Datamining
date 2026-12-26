-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.6ms ]]

local Parent = script:FindFirstAncestor("InterventionShared").Parent
local LocalizationService = game:GetService("LocalizationService")
local NewResult = require(Parent.RobloxAppLocales).Localization.new(LocalizationService.RobloxLocaleId)
local List = {
	{
		threshold = 86400,
		headingPlural = "Feature.InExperienceIntervention.Heading.ChatSuspension.Plural",
		headingSingle = "Feature.InExperienceIntervention.Heading.ChatSuspension.1Day",
		descriptionActive = "Feature.InExperienceIntervention.Description.ChatSuspension.Days",
		descriptionExpired = "Feature.InExperienceIntervention.Description.ChatSuspension.Day.Expired",
		unitInSeconds = 86400,
		descriptionActiveFormatFunction = function(A: number): string
			return (tostring((math.ceil(A / 86400))))
		end
	},
	{
		threshold = 3600,
		headingPlural = "Feature.InExperienceIntervention.Heading.ChatSuspension.MultiHour",
		headingSingle = "Feature.InExperienceIntervention.Heading.ChatSuspension.1Hour",
		descriptionActive = "Feature.InExperienceIntervention.Description.ChatSuspension.Hours",
		descriptionExpired = "Feature.InExperienceIntervention.Description.ChatSuspension.Hour.Expired",
		unitInSeconds = 3600,
		descriptionActiveFormatFunction = function(p1)
			-- upvalues: LocalizationService (copy)
			return DateTime.fromUnixTimestamp(p1):FormatUniversalTime("HH:mm", LocalizationService.RobloxLocaleId)
		end
	},
	{
		threshold = 1,
		headingPlural = "Feature.InExperienceIntervention.Heading.ChatSuspension.MultiMinute",
		headingSingle = "Feature.InExperienceIntervention.Heading.ChatSuspension.1Minute",
		descriptionActive = "Feature.InExperienceIntervention.Description.ChatSuspension.Minutes",
		descriptionExpired = "Feature.InExperienceIntervention.Description.ChatSuspension.Minute.Expired",
		unitInSeconds = 60,
		descriptionActiveFormatFunction = function(p1)
			-- upvalues: LocalizationService (copy)
			return DateTime.fromUnixTimestamp(p1):FormatUniversalTime("mm:ss", LocalizationService.RobloxLocaleId)
		end
	}
}

local function v4(A, Enabled)
	-- upvalues: NewResult (copy), List (copy)
	if Enabled then
		return NewResult:Format("Feature.InExperienceIntervention.Heading.ChatSuspension.Expired")
	end
	local FormatResult = ""
	
	for _, Value in List do
		if A == Value.unitInSeconds then
			FormatResult = NewResult:Format(Value.headingSingle)
			
			return FormatResult
		elseif Value.threshold < A then
			FormatResult = NewResult:Format(Value.headingPlural, { number = math.ceil(A / Value.unitInSeconds) })
			
			return FormatResult
		end
	end
	return FormatResult
end

return function(p1, p2: number)
	-- upvalues: v4 (copy), List (copy), NewResult (copy)
	if p1 == nil or p2 == nil then
		return 0, "", ""
	end
	local Largest = math.max(p1.UnixTimestamp - DateTime.now().UnixTimestamp, 0)
	local A = p2 / 1000000000
	local IsLargestBelow = Largest <= 0
	local FormatResult = ""
	local v1 = v4(A, IsLargestBelow)
	
	for _, Value in List do
		if IsLargestBelow then
			if Value.threshold <= A then
				FormatResult = NewResult:Format(Value.descriptionExpired, { number = math.ceil(A / Value.unitInSeconds) })
				break
			end
		elseif Value.threshold <= Largest then
			FormatResult = NewResult:Format(Value.descriptionActive, { number = Value.descriptionActiveFormatFunction(Largest) })
			break
		end
	end
	return Largest, v1, FormatResult
end