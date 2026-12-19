local Parent = script:FindFirstAncestor("RobloxAppHost").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local FormatReportedErrorModule = require(Parent.RobloxAppHost.formatReportedError)
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it
ItFunction("puts the kind, componentType, name and message on one line", function()
	-- upvalues: ExpectFunction (copy), FormatReportedErrorModule (copy)
	ExpectFunction(FormatReportedErrorModule("Discovery server-driven ui error FailedToBuildChildren", {
		page = "ChartsSortDetail",
		componentType = "VerticalFeed",
		name = "SduiListContent",
		message = "list content prop feedItems is missing from the root VerticalFeed",
		rctPath = "ignored"
	})).toBe("Discovery server-driven ui error FailedToBuildChildren | page=ChartsSortDetail | componentType=VerticalFeed | name=SduiListContent | message=list content prop feedItems is missing from the root VerticalFeed")
	ExpectFunction(FormatReportedErrorModule("plain", nil)).toBe("plain")
end)
ItFunction("appends the report's call-site traceback after the line", function()
	-- upvalues: ExpectFunction (copy), FormatReportedErrorModule (copy)
	ExpectFunction(FormatReportedErrorModule("muted", {
		page = "Charts",
		stack = "Script 'A', Line 1\nScript 'B', Line 2"
	})).toBe("muted | page=Charts\nScript 'A', Line 1\nScript 'B', Line 2")
end)