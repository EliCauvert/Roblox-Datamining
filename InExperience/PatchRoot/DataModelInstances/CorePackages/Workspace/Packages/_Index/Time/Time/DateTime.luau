-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.4ms ]]

local LocalizationService = game:GetService("LocalizationService")
local TimeZoneModule = require(script.Parent.TimeZone)
local Module = {}

function Module.new(p1, p2, p3, p4, p5, p6, p7)
	-- upvalues: Module (copy)
	local Data = {
		dateTime = DateTime.fromUniversalTime(p1 or 1970, p2 or 1, p3 or 1, p4 or 0, p5 or 0, p6 or 0, p7 or 0)
	}
	setmetatable(Data, Module)
	
	return Data
end

function Module.now()
	-- upvalues: Module (copy)
	local Config = { dateTime = DateTime.now() }
	setmetatable(Config, Module)
	
	return Config
end

function Module.fromUnixTimestamp(A: number)
	-- upvalues: Module (copy)
	assert(type(A) == "number", "Invalid argument #1 to fromUnixTimestamp, expected number.")
	local Data = { dateTime = DateTime.fromUnixTimestampMillis(A * 1000) }
	setmetatable(Data, Module)
	
	return Data
end

function Module.fromUnixTimestampMillis(p1)
	-- upvalues: Module (copy)
	assert(type(p1) == "number", "Invalid argument #1 to fromUnixTimestampMillis, expected number.")
	local Data = { dateTime = DateTime.fromUnixTimestampMillis(p1) }
	setmetatable(Data, Module)
	
	return Data
end

function Module.fromIsoDate(p1)
	-- upvalues: Module (copy)
	assert(type(p1) == "string", "Invalid argument #1 to DateTime.fromIsoDate, expected string.")
	local Data = { dateTime = DateTime.fromIsoDate(p1) }
	setmetatable(Data, Module)
	
	return Data
end

function Module:Format(p1, p2, p3)
	-- upvalues: TimeZoneModule (copy), LocalizationService (copy)
	assert(type(p1) == "string", "Invalid argument #1 to Format, expected string.")
	local p4 = p2 or TimeZoneModule.Current
	local p5 = p3 or LocalizationService.RobloxLocaleId
	
	if p4 == TimeZoneModule.UTC then
		return self.dateTime:FormatUniversalTime(p1, p5)
	elseif p4 == TimeZoneModule.Current then
		return self.dateTime:FormatLocalTime(p1, p5)
	else
		error(("Invalid TimeZone \"%s\""):format((tostring(p4))), 2)
	end
end

function Module:GetValues(p1)
	-- upvalues: TimeZoneModule (copy)
	local p2 = p1 or TimeZoneModule.Current
	
	if p2 == TimeZoneModule.UTC then
		return self.dateTime:ToUniversalTime()
	elseif p2 == TimeZoneModule.Current then
		return self.dateTime:ToLocalTime()
	else
		error(("Invalid TimeZone \"%s\""):format((tostring(p2))), 2)
	end
end

function Module.GetUnixTimestamp(p1)
	return if p1.dateTime:ToUniversalTime().Millisecond > 0 then p1.dateTime.UnixTimestamp + p1.dateTime.UnixTimestampMillis % 1000 / 1000 else p1.dateTime.UnixTimestamp
end

function Module:GetIsoDate()
	return self.dateTime:ToIsoDate()
end

function Module:GetLongRelativeTime(_, p1, p2)
	return self:Format("lll", p1, p2)
end

function Module:GetShortRelativeTime(_, p1, p2)
	-- upvalues: TimeZoneModule (copy)
	return self:Format("ll", p1 or TimeZoneModule.Current, p2)
end

Module.__index = Module

return Module