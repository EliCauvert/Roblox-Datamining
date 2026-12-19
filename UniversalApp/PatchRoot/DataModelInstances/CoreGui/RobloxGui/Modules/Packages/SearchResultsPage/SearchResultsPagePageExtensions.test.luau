local JestGlobalsModule = require(script:FindFirstAncestor("SearchResultsPage").Parent.Dev.JestGlobals)
local SearchResultsPagePageExtensionsModule = require(script.Parent.SearchResultsPagePageExtensions)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it

local function keyOf(SearchUuid)
	-- upvalues: SearchResultsPagePageExtensionsModule (copy)
	return SearchResultsPagePageExtensionsModule.dataKey({
		searchKeyword = "cats",
		globalSessionId = "g",
		searchUuid = SearchUuid
	})
end

DescribeFunction("SearchResultsPage data key", function()
	-- upvalues: ItFunction (copy), ExpectFunction (copy), keyOf (copy)
	ItFunction("is SearchPage joined to the search's uuid", function()
		-- upvalues: ExpectFunction (upval), keyOf (upval)
		ExpectFunction(keyOf("abc-123")).toBe("SearchPage-abc-123")
	end)
	ItFunction("differs for each search, so a new search never reuses the last one's data", function()
		-- upvalues: ExpectFunction (upval), keyOf (upval)
		ExpectFunction(keyOf("a")).never.toBe(keyOf("b"))
	end)
end)