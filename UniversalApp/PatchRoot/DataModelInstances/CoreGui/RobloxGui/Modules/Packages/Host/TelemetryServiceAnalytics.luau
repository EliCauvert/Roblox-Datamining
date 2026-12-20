local function withCodebase(p1)
	local CustomFields = {}
	
	if p1 and p1.customFields then
		for i, customField in p1.customFields do
			CustomFields[i] = customField
		end
	end
	CustomFields.app_codebase = "lua-apps-next"
	
	return if p1 then {
		eventContext = p1.eventContext,
		standardizedFields = p1.standardizedFields,
		customFields = CustomFields,
		legacyOverrideTargetForEventIngest = p1.legacyOverrideTargetForEventIngest
	} else { customFields = CustomFields }
end

return table.freeze({
	logEvent = function(Config, p2)
		-- upvalues: withCodebase (copy)
		game:GetService("TelemetryService"):LogEvent(Config, (withCodebase(p2)))
	end,
	logCounter = function(Config, p2, ...)
		-- upvalues: withCodebase (copy)
		game:GetService("TelemetryService"):LogCounter(Config, withCodebase(p2), ...)
	end,
	logStat = function(Config, p2, Value)
		-- upvalues: withCodebase (copy)
		game:GetService("TelemetryService"):LogStat(Config, withCodebase(p2), Value)
	end
})