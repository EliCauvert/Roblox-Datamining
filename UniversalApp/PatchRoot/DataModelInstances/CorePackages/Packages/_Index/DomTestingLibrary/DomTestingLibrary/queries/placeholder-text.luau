local _ = require(script.Parent.Parent.Parent.LuauPolyfill)
local CheckContainerTypeFunction = require(script.Parent.Parent.helpers).checkContainerType
local _ = require(script.Parent.Parent.types)
local AllUtilsModule = require(script.Parent["all-utils"])
local QueryAllByAttributeFunction = AllUtilsModule.queryAllByAttribute
local BuildQueriesFunction = AllUtilsModule.buildQueries

local function queryAllByPlaceholderText(...)
	-- upvalues: CheckContainerTypeFunction (copy), QueryAllByAttributeFunction (copy)
	CheckContainerTypeFunction(({ ... })[1])
	
	return QueryAllByAttributeFunction("PlaceholderText", ...)
end

local QueryAll = require(script.Parent.Parent["query-helpers"]).wrapAllByQueryWithSuggestion(queryAllByPlaceholderText, debug.info(queryAllByPlaceholderText, "n"), "queryAll")
local Queries2, Queries3, Queries4, Queries5
Module.queryByPlaceholderText, Queries2, Queries3, Queries4, Queries5 = BuildQueriesFunction(queryAllByPlaceholderText, function(_, p1): string
	return ("Found multiple elements with the placeholder text of: %s"):format((tostring(p1)))
end, function(_, p1): string
	return ("Unable to find an element with the placeholder text of: %s"):format((tostring(p1)))
end)
local Module = {
	queryAllByPlaceholderText = QueryAll,
	getByPlaceholderText = Queries3,
	getAllByPlaceholderText = Queries2,
	findAllByPlaceholderText = Queries4,
	findByPlaceholderText = Queries5
}

return Module