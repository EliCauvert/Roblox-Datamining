local _ = require(script.Parent.Parent.Parent.LuauPolyfill)
local CheckContainerTypeFunction = require(script.Parent.Parent.helpers).checkContainerType
local _ = require(script.Parent.Parent.types)
local AllUtilsModule = require(script.Parent["all-utils"])
local QueryAllByAttributeFunction = AllUtilsModule.queryAllByAttribute
local GetConfigFunction = AllUtilsModule.getConfig
local BuildQueriesFunction = AllUtilsModule.buildQueries

local function _()
	-- upvalues: GetConfigFunction (copy)
	return GetConfigFunction().testIdAttribute
end

local function queryAllByTestId(...)
	-- upvalues: CheckContainerTypeFunction (copy), QueryAllByAttributeFunction (copy), GetConfigFunction (copy)
	CheckContainerTypeFunction(({ ... })[1])
	
	return QueryAllByAttributeFunction(GetConfigFunction().testIdAttribute, ...)
end

local QueryAll = require(script.Parent.Parent["query-helpers"]).wrapAllByQueryWithSuggestion(queryAllByTestId, debug.info(queryAllByTestId, "n"), "queryAll")
local Queries2, Queries3, Queries4, Queries5
Module.queryByTestId, Queries2, Queries3, Queries4, Queries5 = BuildQueriesFunction(queryAllByTestId, function(_, p1): string
	-- upvalues: GetConfigFunction (copy)
	return ("Found multiple elements by: [%s=\"%s\"]"):format(GetConfigFunction().testIdAttribute, (tostring(p1)))
end, function(_, p1): string
	-- upvalues: GetConfigFunction (copy)
	return ("Unable to find an element by: [%s=\"%s\"]"):format(GetConfigFunction().testIdAttribute, (tostring(p1)))
end)
local Module = {
	queryAllByTestId = QueryAll,
	getByTestId = Queries3,
	getAllByTestId = Queries2,
	findAllByTestId = Queries4,
	findByTestId = Queries5
}

return Module