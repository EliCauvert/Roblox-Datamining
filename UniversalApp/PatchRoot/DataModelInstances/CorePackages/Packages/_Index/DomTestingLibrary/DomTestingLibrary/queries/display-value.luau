local Array = require(script.Parent.Parent.Parent.LuauPolyfill).Array
local QuerySelectorAllFunction = require(script.Parent.Parent.jsHelpers.querySelectors).querySelectorAll
local CheckContainerTypeFunction = require(script.Parent.Parent.helpers).checkContainerType
local _ = require(script.Parent.Parent.types)
local AllUtilsModule = require(script.Parent["all-utils"])
local _ = AllUtilsModule.getNodeText
local Matches = AllUtilsModule.matches
local FuzzyMatches = AllUtilsModule.fuzzyMatches
local MakeNormalizerFunction = AllUtilsModule.makeNormalizer
local BuildQueriesFunction = AllUtilsModule.buildQueries

local function queryAllByDisplayValue(p1, p2, p3)
	-- upvalues: CheckContainerTypeFunction (copy), Matches (copy), FuzzyMatches (copy), MakeNormalizerFunction (copy), Array (copy), QuerySelectorAllFunction (copy)
	local T = if p3 == nil then {} else p3
	local NoExact = T.exact == nil or T.exact
	local CollapseWhitespace = T.collapseWhitespace
	local Trim = T.trim
	local Normalizer = T.normalizer
	CheckContainerTypeFunction(p1)
	local Matches1 = if NoExact then Matches else FuzzyMatches
	local Normalizer1 = MakeNormalizerFunction({
		collapseWhitespace = CollapseWhitespace,
		trim = Trim,
		normalizer = Normalizer
	})
	
	return Array.filter(QuerySelectorAllFunction(p1, { "TextBox" }), function(p4)
		-- upvalues: Matches1 (copy), p2 (copy), Normalizer1 (copy)
		return Matches1(p4.Text, p4, p2, Normalizer1)
	end)
end

local QueryAll = require(script.Parent.Parent["query-helpers"]).wrapAllByQueryWithSuggestion(queryAllByDisplayValue, debug.info(queryAllByDisplayValue, "n"), "queryAll")
local Queries2, Queries3, Queries4, Queries5
Module.queryByDisplayValue, Queries2, Queries3, Queries4, Queries5 = BuildQueriesFunction(queryAllByDisplayValue, function(_, p1): string
	return ("Found multiple elements with the display value: %s."):format((tostring(p1)))
end, function(_, p1): string
	return ("Unable to find an element with the display value: %s."):format((tostring(p1)))
end)
local Module = {
	queryAllByDisplayValue = QueryAll,
	getByDisplayValue = Queries3,
	getAllByDisplayValue = Queries2,
	findAllByDisplayValue = Queries4,
	findByDisplayValue = Queries5
}

return Module