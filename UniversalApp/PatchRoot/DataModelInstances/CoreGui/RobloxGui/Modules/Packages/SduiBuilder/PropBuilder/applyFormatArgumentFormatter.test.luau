local SduiBuilder = script:FindFirstAncestor("SduiBuilder")
local Parent = SduiBuilder.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local Jest = JestGlobalsModule.jest
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(JestGlobalsModule.afterEach)
JestGlobalsModule.beforeEach(function()
	-- upvalues: Callback (copy)
	Callback()
end)
Jest.mock(SduiBuilder.SduiLogger, function()
	-- upvalues: Jest (copy)
	return { reportError = Jest.fn() }
end)
local ApplyFormatArgumentFormatterFunction = require(script.Parent.applyFormatArgumentFormatter).applyFormatArgumentFormatter
local LocalizationService = game:GetService("LocalizationService")

local function dateFormatter(Pattern)
	return {
		type = "TYPE_DATE_FORMAT",
		config = { type = "date_config", value = { pattern = Pattern } }
	}
end

DescribeFunction("applyFormatArgFormatter", function()
	-- upvalues: DescribeFunction (copy), ItFunction (copy), LocalizationService (copy), ApplyFormatArgumentFormatterFunction (copy), dateFormatter (copy), ExpectFunction (copy)
	DescribeFunction("TYPE_DATE_FORMAT", function()
		-- upvalues: ItFunction (upval), LocalizationService (upval), ApplyFormatArgumentFormatterFunction (upval), dateFormatter (upval), ExpectFunction (upval)
		ItFunction("formats unix seconds as a number", function()
			-- upvalues: LocalizationService (upval), ApplyFormatArgumentFormatterFunction (upval), dateFormatter (upval), ExpectFunction (upval)
			local _DateTime = DateTime.fromIsoDate("2020-06-01T12:00:00Z")
			assert(_DateTime, "fromIsoDate must parse fixture")
			ExpectFunction((ApplyFormatArgumentFormatterFunction(_DateTime.UnixTimestamp, dateFormatter("yyyy-MM-dd"), "TestPage"))).toBe((_DateTime:FormatLocalTime("yyyy-MM-dd", LocalizationService.RobloxLocaleId)))
		end)
		ItFunction("formats an ISO 8601 string (Z)", function()
			-- upvalues: LocalizationService (upval), ApplyFormatArgumentFormatterFunction (upval), dateFormatter (upval), ExpectFunction (upval)
			local _DateTime = DateTime.fromIsoDate("2020-06-01T12:00:00Z")
			assert(_DateTime, "fromIsoDate must parse fixture")
			ExpectFunction((ApplyFormatArgumentFormatterFunction("2020-06-01T12:00:00Z", dateFormatter("yyyy-MM-dd"), "TestPage"))).toBe((_DateTime:FormatLocalTime("yyyy-MM-dd", LocalizationService.RobloxLocaleId)))
		end)
		ItFunction("formats an ISO string with .NET-style fractional seconds", function()
			-- upvalues: LocalizationService (upval), ApplyFormatArgumentFormatterFunction (upval), dateFormatter (upval), ExpectFunction (upval)
			local _DateTime = DateTime.fromIsoDate("2026-04-13T22:20:23.2930000Z")
			
			if _DateTime ~= nil then
				ExpectFunction((ApplyFormatArgumentFormatterFunction("2026-04-13T22:20:23.2930000Z", dateFormatter("yyyy-MM-dd"), "TestPage"))).toBe((_DateTime:FormatLocalTime("yyyy-MM-dd", LocalizationService.RobloxLocaleId)))
				
				return
			end
		end)
		ItFunction("formats { seconds = ISO string }", function()
			-- upvalues: LocalizationService (upval), ApplyFormatArgumentFormatterFunction (upval), dateFormatter (upval), ExpectFunction (upval)
			local _DateTime = DateTime.fromIsoDate("2020-06-01T12:00:00Z")
			assert(_DateTime, "fromIsoDate must parse fixture")
			ExpectFunction((ApplyFormatArgumentFormatterFunction({ seconds = "2020-06-01T12:00:00Z" }, dateFormatter("yyyy-MM-dd"), "TestPage"))).toBe((_DateTime:FormatLocalTime("yyyy-MM-dd", LocalizationService.RobloxLocaleId)))
		end)
		ItFunction("returns nil for unparseable string values", function()
			-- upvalues: ApplyFormatArgumentFormatterFunction (upval), dateFormatter (upval), ExpectFunction (upval)
			ExpectFunction((ApplyFormatArgumentFormatterFunction("not-a-date", dateFormatter("yyyy-MM-dd"), "TestPage"))).toBeNil()
		end)
		ItFunction("falls back to default pattern L when config is omitted", function()
			-- upvalues: LocalizationService (upval), ApplyFormatArgumentFormatterFunction (upval), ExpectFunction (upval)
			local _DateTime = DateTime.fromIsoDate("2020-06-01T12:00:00Z")
			assert(_DateTime, "fromIsoDate must parse fixture")
			ExpectFunction((ApplyFormatArgumentFormatterFunction(_DateTime.UnixTimestamp, { type = "TYPE_DATE_FORMAT" }, "TestPage"))).toBe((_DateTime:FormatLocalTime("L", LocalizationService.RobloxLocaleId)))
		end)
	end)
end)