local JestGlobalsModule = require(script:FindFirstAncestor("DiscoverySdui").Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local FilterAndStringifyAnalyticsDataModule = require(script.Parent.filterAndStringifyAnalyticsData)
DescribeFunction("filterAndStringifyAnalyticsData", function()
	-- upvalues: ItFunction (copy), FilterAndStringifyAnalyticsDataModule (copy), ExpectFunction (copy)
	ItFunction("SHOULD keep string-keyed scalar entries as strings and give nil when none is left", function()
		-- upvalues: FilterAndStringifyAnalyticsDataModule (upval), ExpectFunction (upval)
		ExpectFunction(FilterAndStringifyAnalyticsDataModule({
			id = "9",
			position = 3,
			isAd = false,
			nested = { 1 },
			[1] = "x"
		})).toEqual({ id = "9", position = "3", isAd = "false" })
		ExpectFunction(FilterAndStringifyAnalyticsDataModule({ nested = { 1 }, [1] = "x" })).toBe(nil)
		ExpectFunction(FilterAndStringifyAnalyticsDataModule("not a table")).toBe(nil)
	end)
end)