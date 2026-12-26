-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local Parent = script:FindFirstAncestor("AppChat").Parent
local _ = require(Parent.Time).DateTime
local NewResult = require(Parent.RobloxAppLocales).Localization.new(game:GetService("LocalizationService").RobloxLocaleId)

return function(p1)
	-- upvalues: NewResult (copy)
	local UnixTimestampDelta = DateTime.now().UnixTimestamp - p1.dateTime.UnixTimestamp
	
	if UnixTimestampDelta < 60 then
		return NewResult:Format("Feature.Chat.Label.TimestampNow")
	elseif UnixTimestampDelta < 3600 then
		local FlooredUnixTimestampDelta = math.floor(UnixTimestampDelta / 60)
		
		if FlooredUnixTimestampDelta == 1 then
			return NewResult:Format("Feature.Chat.Label.TimestampOneMinuteAbbreviated")
		else
			return NewResult:Format("Feature.Chat.Label.TimestampMinutesAbbreviatedPlural", { num_minutes = FlooredUnixTimestampDelta })
		end
	elseif UnixTimestampDelta < 86400 then
		local FlooredUnixTimestampDelta = math.floor(UnixTimestampDelta / 3600)
		
		if FlooredUnixTimestampDelta == 1 then
			return NewResult:Format("Feature.Chat.Label.TimestampOneHourAbbreviated")
		else
			return NewResult:Format("Feature.Chat.Label.TimestampHoursAbbreviatedPlural", { num_hours = FlooredUnixTimestampDelta })
		end
	elseif UnixTimestampDelta < 604800 then
		local FlooredUnixTimestampDelta = math.floor(UnixTimestampDelta / 86400)
		
		if FlooredUnixTimestampDelta == 1 then
			return NewResult:Format("Feature.Chat.Label.TimestampOneDayAbbreviated")
		else
			return NewResult:Format("Feature.Chat.Label.TimestampDaysAbbreviatedPlural", { num_days = FlooredUnixTimestampDelta })
		end
	elseif UnixTimestampDelta < 2592000 then
		local FlooredUnixTimestampDelta = math.floor(UnixTimestampDelta / 604800)
		
		if FlooredUnixTimestampDelta == 1 then
			return NewResult:Format("Feature.Chat.Label.TimestampOneWeekAbbreviated")
		else
			return NewResult:Format("Feature.Chat.Label.TimestampWeeksAbbreviatedPlural", { num_weeks = FlooredUnixTimestampDelta })
		end
	else
		return p1:Format("ll")
	end
end