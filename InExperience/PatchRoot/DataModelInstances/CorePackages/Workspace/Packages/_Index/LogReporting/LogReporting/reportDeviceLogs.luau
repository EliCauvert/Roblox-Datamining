-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.1ms ]]

local Parent = script:FindFirstAncestor("LogReporting").Parent
local FFlagEnableLuaLogReporterMultipleLogs = require(Parent.SharedFlags).FFlagEnableLuaLogReporterMultipleLogs
local Base64 = require(Parent.AuthCommon).Utils.Base64
local _Random = Random.new()

local function generateHexString(A): string
	-- upvalues: _Random (ref)
	local Text = ""
	
	for _ = 1, A do
		local NextIntegerResult: number = _Random:NextInteger(1, 16)
		Text ..= string.sub("0123456789abcdef", NextIntegerResult, NextIntegerResult)
	end
	return Text
end

local function setHexStringSeed(p1)
	-- upvalues: _Random (ref)
	_Random = Random.new(p1)
end

local function generateLogMetadata(p1, p2, VoiceEnabled, OmitUserId)
	-- upvalues: _Random (ref), generateHexString (copy), Base64 (copy)
	_Random = Random.new((math.floor(tick() * 1000 + p1)))
	
	if OmitUserId then
		_Random = Random.new()
	end
	local HexString = generateHexString(10)
	local Formatted = string.format("%s-%s-%s-%s-%s", generateHexString(8), generateHexString(4), generateHexString(4), generateHexString(4), (generateHexString(12)))
	local HexString1 = generateHexString(64)
	local Attributes = { reportId = HexString }
	
	if not OmitUserId then
		Attributes.userId = p1 and tostring(p1) or ""
	end
	Attributes.placeId = tostring(p2)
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

return function(LogReporterService, p1, p2, VoiceEnabled, p3)
	-- upvalues: generateLogMetadata (copy), FFlagEnableLuaLogReporterMultipleLogs (copy)
	local LogMetadata = generateLogMetadata(p1, p2, VoiceEnabled, p3 and p3.omitUserId)
	
	if FFlagEnableLuaLogReporterMultipleLogs and game:GetEngineFeature("LogReporterMultipleLogs") then
		LogReporterService:ReportMultipleLogs(LogMetadata.fingerprint, LogMetadata.uuid, LogMetadata.desc, LogMetadata.attributes, {}, 2)
	else
		LogReporterService:ReportLog(LogMetadata.fingerprint, LogMetadata.uuid, LogMetadata.desc, LogMetadata.attributes, {})
	end
	return { url = LogMetadata.url, reportId = LogMetadata.reportId }
end