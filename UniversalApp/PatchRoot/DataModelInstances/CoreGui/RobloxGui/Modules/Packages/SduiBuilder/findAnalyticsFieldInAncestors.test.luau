local JestGlobalsModule = require(script:FindFirstAncestor("SduiBuilder").Parent.Dev.JestGlobals)
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it
local FindAnalyticsFieldInAncestorsModule = require(script.Parent.findAnalyticsFieldInAncestors)
ItFunction("should return proper result for 0 depth analyticsContext with missing ancestorAnalyticsData", function()
	-- upvalues: FindAnalyticsFieldInAncestorsModule (copy), ExpectFunction (copy)
	ExpectFunction((FindAnalyticsFieldInAncestorsModule("a", { analyticsData = { a = 1, b = 2 } }))).toBe(1)
end)
ItFunction("should return nil result for nil analyticsContext", function()
	-- upvalues: FindAnalyticsFieldInAncestorsModule (copy), ExpectFunction (copy)
	ExpectFunction((FindAnalyticsFieldInAncestorsModule("a", nil))).toBeNil()
end)
ItFunction("should return proper result for analyticsContext with fields only in parent", function()
	-- upvalues: FindAnalyticsFieldInAncestorsModule (copy), ExpectFunction (copy)
	ExpectFunction((FindAnalyticsFieldInAncestorsModule("a", {
		analyticsData = {},
		ancestorAnalyticsData = { a = 1, b = 2 }
	}))).toBe(1)
end)
ItFunction("should return proper result for analyticsContext with fields only in base", function()
	-- upvalues: FindAnalyticsFieldInAncestorsModule (copy), ExpectFunction (copy)
	ExpectFunction((FindAnalyticsFieldInAncestorsModule("a", {
		analyticsData = { a = 1, b = 2 },
		ancestorAnalyticsData = {}
	}))).toBe(1)
end)
ItFunction("should find field in parent for analyticsContext with fields in both", function()
	-- upvalues: FindAnalyticsFieldInAncestorsModule (copy), ExpectFunction (copy)
	ExpectFunction((FindAnalyticsFieldInAncestorsModule("b", {
		analyticsData = { a = 1 },
		ancestorAnalyticsData = { b = 2 }
	}))).toBe(2)
end)
ItFunction("should find field in nearest ancestor", function()
	-- upvalues: FindAnalyticsFieldInAncestorsModule (copy), ExpectFunction (copy)
	ExpectFunction((FindAnalyticsFieldInAncestorsModule("a", {
		analyticsData = { a = 1 },
		ancestorAnalyticsData = { a = 2 }
	}))).toBe(1)
end)
ItFunction("should return default if field missing in analyticsData", function()
	-- upvalues: FindAnalyticsFieldInAncestorsModule (copy), ExpectFunction (copy)
	ExpectFunction((FindAnalyticsFieldInAncestorsModule("b", {
		analyticsData = { a = 1 },
		ancestorAnalyticsData = { a = 2 }
	}, 3))).toBe(3)
end)