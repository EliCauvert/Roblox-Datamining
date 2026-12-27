local Parent = script:FindFirstAncestor("LogReporting").Parent
local FFlagEnableLuaLogReporterMultipleLogs = require(Parent.SharedFlags).FFlagEnableLuaLogReporterMultipleLogs
local Base64 = require(Parent.AuthCommon).Utils.Base64
local _Random = Random.new()

local function generateHexString(p1): string
	-- upvalues: _Random (ref)
	local Text = ""
	
	for _ = 1, p1 do
		local NextIntegerResult: number = _Random:NextInteger(1, 16)
		Text ..= string.sub("0123456789abcdef", NextIntegerResult, NextIntegerResult)
	end
	return Text
end

local function _(p2)
	-- upvalues: _Random (ref)
	_Random = Random.new(p2)
end

local function generateLogMetadata(p2, p3, VoiceEnabled, OmitUserId)
	-- upvalues: _Random (ref), generateHexString (copy), Base64 (copy)
	_Random = if OmitUserId then Random.new() else Random.new((math.floor(tick() * 1000 + p2)))
	local HexString = generateHexString(10)
	local Formatted = string.format("%s-%s-%s-%s-%s", generateHexString(8), generateHexString(4), generateHexString(4), generateHexString(4), (generateHexString(12)))
	local HexString1 = generateHexString(64)
	local Attributes = { reportId = HexString }
	
	if not OmitUserId then
		Attributes.userId = p2 and tostring(p2) or ""
	end
	Attributes.placeId = tostring(p3)
	Attributes.voiceEnabled = VoiceEnabled
	
	return {
		desc = "clientDump",
		url = string.format("https://console.backtrace.rbx.com/p/LogReports/debug?time=all&filters=%s", Base64.Encode("[[\"reportId\",\"equal\",\"" .. HexString .. "\"]]"):sub(0, -2)),
		reportId = HexString,
		fingerprint = Base64.Encode(HexString1):sub(0, -2),
		uuid = Formatted,
		attributes = Attributes
	}
end

return function(LogReporterService, p2, p3, VoiceEnabled, p4)
	-- upvalues: generateLogMetadata (copy), FFlagEnableLuaLogReporterMultipleLogs (copy)
	local LogMetadata = generateLogMetadata(p2, p3, VoiceEnabled, p4 and p4.omitUserId)
	
	if FFlagEnableLuaLogReporterMultipleLogs and game:GetEngineFeature("LogReporterMultipleLogs") then
		LogReporterService:ReportMultipleLogs(LogMetadata.fingerprint, LogMetadata.uuid, LogMetadata.desc, LogMetadata.attributes, {}, 2)
	else
		LogReporterService:ReportLog(LogMetadata.fingerprint, LogMetadata.uuid, LogMetadata.desc, LogMetadata.attributes, {})
	end
	return { url = LogMetadata.url, reportId = LogMetadata.reportId }
end