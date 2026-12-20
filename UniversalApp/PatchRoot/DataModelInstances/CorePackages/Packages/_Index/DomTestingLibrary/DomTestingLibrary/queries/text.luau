local Array = require(script.Parent.Parent.Parent.LuauPolyfill).Array
local QuerySelectorsModule = require(script.Parent.Parent.jsHelpers.querySelectors)
local MatchesFunction = QuerySelectorsModule.matches
local QuerySelectorAllFunction = QuerySelectorsModule.querySelectorAll
local CheckContainerTypeFunction = require(script.Parent.Parent.helpers).checkContainerType
local _ = require(script.Parent.Parent.types)
local AllUtilsModule = require(script.Parent["all-utils"])
local FuzzyMatches = AllUtilsModule.fuzzyMatches
local Matches = AllUtilsModule.matches
local MakeNormalizerFunction = AllUtilsModule.makeNormalizer
local GetNodeTextFunction = AllUtilsModule.getNodeText
local BuildQueriesFunction = AllUtilsModule.buildQueries
local GetConfigFunction = AllUtilsModule.getConfig

local function queryAllByText(p1, p2, p3)
	-- upvalues: GetConfigFunction (copy), CheckContainerTypeFunction (copy), Matches (copy), FuzzyMatches (copy), MakeNormalizerFunction (copy), MatchesFunction (copy), Array (copy), QuerySelectorAllFunction (copy), GetNodeTextFunction (copy)
	local T = if p3 == nil then {} else p3
	local List = if T.selector == nil then { "." } else T.selector
	local NoExact = T.exact == nil or T.exact
	local CollapseWhitespace = T.collapseWhitespace
	local Trim = T.trim
	local DefaultIgnore = if T.ignore == nil then GetConfigFunction().defaultIgnore else T.ignore
	local Normalizer = T.normalizer
	CheckContainerTypeFunction(p1)
	local Matches1 = if NoExact then Matches else FuzzyMatches
	local Normalizer1 = MakeNormalizerFunction({
		collapseWhitespace = CollapseWhitespace,
		trim = Trim,
		normalizer = Normalizer
	})
	
	return Array.filter(Array.filter(Array.concat({}, if MatchesFunction(p1, List) then { p1 } else {}, QuerySelectorAllFunction(p1, List)), function(p4): boolean
		-- upvalues: DefaultIgnore (copy), MatchesFunction (upval)
		return not (#DefaultIgnore > 0) or not MatchesFunction(p4, DefaultIgnore)
	end), function(p4)
		-- upvalues: Matches1 (copy), GetNodeTextFunction (upval), p2 (copy), Normalizer1 (copy)
		return Matches1(GetNodeTextFunction(p4), p4, p2, Normalizer1)
	end)
end

local QueryAll = require(script.Parent.Parent["query-helpers"]).wrapAllByQueryWithSuggestion(queryAllByText, debug.info(queryAllByText, "n"), "queryAll")
local Queries2, Queries3, Queries4, Queries5
TextModule.queryByText, Queries2, Queries3, Queries4, Queries5 = BuildQueriesFunction(queryAllByText, function(_, p1): string
	return ("Found multiple elements with the text: %s"):format((tostring(p1)))
end, function(_, p1, p2): string
	-- upvalues: MakeNormalizerFunction (copy)
	local T = if p2 == nil then {} else p2
	local v1 = MakeNormalizerFunction({
		collapseWhitespace = T.collapseWhitespace,
		trim = T.trim,
		normalizer = T.normalizer
	})((tostring(p1)))
	local IsNotTextMatch = v1 ~= tostring(p1)
	
	return ("Unable to find an element with the text: %s. This could be because the text is broken up by multiple elements. In this case, you can provide a function for your text matcher to make your matcher more flexible."):format((tostring(if IsNotTextMatch then ("%s (normalized from '%s')"):format(v1, (tostring(p1))) else p1)))
end)
local TextModule = {
	queryAllByText = QueryAll,
	getByText = Queries3,
	getAllByText = Queries2,
	findAllByText = Queries4,
	findByText = Queries5
}

return TextModule