-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local NewResult = require(script:FindFirstAncestor("InterventionShared").Parent.RobloxAppLocales).Localization.new(game:GetService("LocalizationService").RobloxLocaleId)
local List = {
	{
		threshold = 1380,
		unit = 1440,
		headingPlural = "Feature.InExperienceIntervention.Description.CannotSendDays",
		headingSingle = "Feature.InExperienceIntervention.Description.CannotSend1Day"
	},
	{
		threshold = 59,
		unit = 60,
		headingPlural = "Feature.InExperienceIntervention.Description.CannotSendHours",
		headingSingle = "Feature.InExperienceIntervention.Description.CannotSend1Hour"
	},
	{
		threshold = 1,
		unit = 1,
		headingPlural = "Feature.InExperienceIntervention.Description.CannotSend",
		headingSingle = "Feature.InExperienceIntervention.Description.CannotSend1Min"
	}
}

return function(p1)
	-- upvalues: List (copy), NewResult (copy)
	local FormatResult = ""
	
	for _, Value in List do
		if Value.threshold <= p1 then
			local CeiledUnit = math.ceil(p1 / Value.unit)
			
			if CeiledUnit == 1 then
				return (NewResult:Format(Value.headingSingle))
			else
				FormatResult = NewResult:Format(Value.headingPlural, { number = CeiledUnit })
				
				return FormatResult
			end
		end
	end
	return FormatResult
end