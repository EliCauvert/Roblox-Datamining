-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local TelemetryService = game:GetService("TelemetryService")
local Module = {}
Module.__index = Module

function Module.new(_eventConfig, p1)
	-- upvalues: Module (copy)
	local Meta = setmetatable({
		_eventConfig = _eventConfig,
		_lastReportedTimestampBySeverity = {},
		_reportingInterval = p1 or 300,
		_lastReportedEventBySeverity = {}
	}, Module)
	Meta._lastReportedTimestampBySeverity.NO_SEVERITY = nil
	Meta._lastReportedEventBySeverity.NO_SEVERITY = nil
	
	return Meta
end

function Module:getCurrentTimeStamp(): number
	return os.time()
end

function Module:reportEvent(Count, CustomFields, Tag_severity)
	-- upvalues: TelemetryService (copy)
	local Flag = false
	local CurrentTimeStamp = self:getCurrentTimeStamp()
	local Tag_severity1 = Tag_severity or "NO_SEVERITY"
	local LastReportedTimestampBySeverityEntry = self._lastReportedTimestampBySeverity[Tag_severity1]
	
	if LastReportedTimestampBySeverityEntry == nil or self._reportingInterval <= CurrentTimeStamp - LastReportedTimestampBySeverityEntry then
		Flag = true
	end
	if Flag then
		if Tag_severity ~= nil then
			if CustomFields == nil then
				CustomFields = { tag_severity = Tag_severity }
			elseif type(CustomFields) == "table" then
				CustomFields.tag_severity = Tag_severity
			end
		end
		TelemetryService:LogCounter(self._eventConfig, { customFields = CustomFields }, Count or 1)
		self._lastReportedTimestampBySeverity[Tag_severity1] = CurrentTimeStamp
		self._lastReportedEventBySeverity[Tag_severity1] = { count = Count, customFields = CustomFields }
	end
end

return Module