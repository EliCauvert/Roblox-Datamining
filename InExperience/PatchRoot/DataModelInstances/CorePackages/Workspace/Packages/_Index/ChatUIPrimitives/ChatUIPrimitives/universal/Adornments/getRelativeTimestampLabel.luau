-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local List = {
	{
		limitMs = 3600000,
		unitMs = 60000,
		oneKey = "TimestampOneMinuteAbbreviated",
		pluralKey = "TimestampMinutesAbbreviatedPlural",
		argName = "num_minutes"
	},
	{
		limitMs = 86400000,
		unitMs = 3600000,
		oneKey = "TimestampOneHourAbbreviated",
		pluralKey = "TimestampHoursAbbreviatedPlural",
		argName = "num_hours"
	},
	{
		limitMs = 604800000,
		unitMs = 86400000,
		oneKey = "TimestampOneDayAbbreviated",
		pluralKey = "TimestampDaysAbbreviatedPlural",
		argName = "num_days"
	},
	{
		limitMs = 2592000000,
		unitMs = 604800000,
		oneKey = "TimestampOneWeekAbbreviated",
		pluralKey = "TimestampWeeksAbbreviatedPlural",
		argName = "num_weeks"
	}
}

return function(p1, p2, Callback, Callback1)
	-- upvalues: List (copy)
	local Largest = math.max(p2 - p1, 0)
	
	if Largest < 60000 then
		return Callback("Feature.Chat.Label.TimestampNow")
	end
	for _, Value in List do
		if Largest < Value.limitMs then
			local LargestRatio = Largest // Value.unitMs
			
			if LargestRatio == 1 then
				return Callback("Feature.Chat.Label." .. Value.oneKey)
			else
				return Callback("Feature.Chat.Label." .. Value.pluralKey, { [Value.argName] = LargestRatio })
			end
		end
	end
	return Callback1(p1, p2)
end