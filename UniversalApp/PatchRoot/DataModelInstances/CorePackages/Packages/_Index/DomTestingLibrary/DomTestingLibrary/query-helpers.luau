local LuauPolyfillModule = require(script.Parent.Parent.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local Object = LuauPolyfillModule.Object
local Set = LuauPolyfillModule.Set
local String = LuauPolyfillModule.String
local QuerySelectorAllFunction = require(script.Parent.jsHelpers.querySelectors).querySelectorAll
local list = { "PlaceholderText", "Image" }
local _ = require(script.Parent.types)
local GetSuggestedQueryFunction = require(script.Parent.suggestions).getSuggestedQuery
local MatchesModule = require(script.Parent.matches)
local FuzzyMatches = MatchesModule.fuzzyMatches
local Matches = MatchesModule.matches
local MakeNormalizerFunction = MatchesModule.makeNormalizer
local WaitForFunction = require(script.Parent["wait-for"]).waitFor
local GetConfigFunction = require(script.Parent.config).getConfig
local GetNodeTestIdFunction = require(script.Parent["get-node-test-id"]).getNodeTestId

local function getElementError(Message, p1)
	-- upvalues: GetConfigFunction (copy)
	return GetConfigFunction().getElementError(Message, p1)
end

local function getMultipleElementsFoundError(Message, p1)
	-- upvalues: getElementError (copy)
	return getElementError(("%s\n\n(If this is intentional, then use the `*AllBy*` variant of the query (like `queryAllByText`, `getAllByText`, or `findAllByText`))."):format(Message), p1)
end

local function queryAllByAttribute(AttributeName, p1, p2, p3)
	-- upvalues: Matches (copy), FuzzyMatches (copy), MakeNormalizerFunction (copy), Array (copy), QuerySelectorAllFunction (copy), list (copy), GetConfigFunction (copy), GetNodeTestIdFunction (copy)
	local T = if p3 == nil then {} else p3
	local NoExact = T.exact == nil or T.exact
	local CollapseWhitespace = T.collapseWhitespace
	local Trim = T.trim
	local Normalizer = T.normalizer
	local FuzzyMatches1 = if NoExact == nil then FuzzyMatches else Matches
	local Normalizer1 = MakeNormalizerFunction({
		collapseWhitespace = CollapseWhitespace,
		trim = Trim,
		normalizer = Normalizer
	})
	
	local function _(p4, p5)
		local Success, Result = pcall(function()
			-- upvalues: p4 (copy), p5 (copy)
			return p4[p5]
		end)
		
		return if Success then Result else nil
	end
	
	return Array.filter(QuerySelectorAllFunction(p1, { AttributeName }, if Array.includes(list, AttributeName) then "property" elseif GetConfigFunction().testIdAttribute == AttributeName then "tag" else "attribute"), function(Object)
		-- upvalues: FuzzyMatches1 (copy), Array (upval), list (upval), AttributeName (copy), GetConfigFunction (upval), GetNodeTestIdFunction (upval), p2 (copy), Normalizer1 (copy)
		local Result1 = nil
		if Array.includes(list, AttributeName) then
			local Success, Result = pcall(function()
				-- upvalues: Object (copy), AttributeName (copy)
				return Object[AttributeName]
			end)
			Result1 = if Success then Result else nil
		else
			Result1 = if GetConfigFunction().testIdAttribute == AttributeName then GetNodeTestIdFunction(Object) else Object:GetAttribute(AttributeName)
		end
		return FuzzyMatches1(Result1, Object, p2, Normalizer1)
	end)
end

local function getSuggestionError(p1, p2)
	-- upvalues: GetConfigFunction (copy)
	return GetConfigFunction().getElementError(("A better query is available, try this:\n%s\n"):format(p1:toString()), p2)
end

return {
	getElementError = getElementError,
	wrapAllByQueryWithSuggestion = function(p1, p2, p3)
		-- upvalues: GetConfigFunction (copy), Array (copy), Set (copy), GetSuggestedQueryFunction (copy), String (copy), getSuggestionError (copy)
		return function(p4, ...)
			-- upvalues: p1 (copy), GetConfigFunction (upval), Array (upval), Set (upval), GetSuggestedQueryFunction (upval), p3 (copy), String (upval), p2 (copy), getSuggestionError (upval)
			local list = { ... }
			local v1 = p1(p4, ...)
			local T = if list[#list] == nil then {} else list[#list]
			local ThrowSuggestions = if T.suggest == nil then GetConfigFunction().throwSuggestions else T.suggest
			
			if #v1 ~= 0 and ThrowSuggestions then
				local ConcatResult = Array.concat({}, Array.from(Set.new(Array.map(v1, function(p5)
					-- upvalues: GetSuggestedQueryFunction (upval), p3 (upval)
					local v2 = GetSuggestedQueryFunction(p5, p3)
					
					return if v2 == nil then v2 else v2.toString()
				end))))
				
				if #ConcatResult == 1 and not String.endsWith(p2, GetSuggestedQueryFunction(v1[1], p3).queryName) then
					error(getSuggestionError(ConcatResult[1], p4))
				end
			end
			return v1
		end
	end,
	wrapSingleQueryWithSuggestion = function(p1, p2, p3)
		-- upvalues: GetConfigFunction (copy), GetSuggestedQueryFunction (copy), String (copy), getSuggestionError (copy)
		return function(Container, ...)
			-- upvalues: p1 (copy), GetConfigFunction (upval), GetSuggestedQueryFunction (upval), p3 (copy), String (upval), p2 (copy), getSuggestionError (upval)
			local list = { ... }
			local v1 = p1(Container, ...)
			local T = if list[#list] == nil then {} else list[#list]
			local Suggest = if typeof(T) == "table" and T.suggest ~= nil then T.suggest else GetConfigFunction().throwSuggestions
			
			if v1 and Suggest then
				local v2 = GetSuggestedQueryFunction(v1, p3)
				
				if v2 ~= nil and not String.endsWith(p2, v2.queryName) then
					error(getSuggestionError(v2, Container))
				end
			end
			return v1
		end
	end,
	getMultipleElementsFoundError = getMultipleElementsFoundError,
	queryAllByAttribute = queryAllByAttribute,
	queryByAttribute = function(AttributeName, p1, p2, p3)
		-- upvalues: queryAllByAttribute (copy), getMultipleElementsFoundError (copy)
		local QueryAllByAttributeResult = queryAllByAttribute(AttributeName, p1, p2, p3)
		
		if #QueryAllByAttributeResult > 1 then
			error(getMultipleElementsFoundError(("Found multiple elements by [%s=%s]"):format(AttributeName, (tostring(p2))), p1))
		end
		return if QueryAllByAttributeResult[1] then QueryAllByAttributeResult[1] else nil
	end,
	makeSingleQuery = function(p1, p2)
		-- upvalues: Array (copy), GetConfigFunction (copy), getMultipleElementsFoundError (copy)
		return function(p3, ...)
			-- upvalues: p1 (copy), Array (upval), GetConfigFunction (upval), getMultipleElementsFoundError (upval), p2 (copy)
			local v1 = p1(p3, ...)
			
			if #v1 > 1 then
				error(getMultipleElementsFoundError(("%s\n\nHere are the matching elements:\n\n%s"):format(tostring(p2(p3, ...)), (Array.join(Array.map(v1, function(p4)
					-- upvalues: GetConfigFunction (upval)
					return GetConfigFunction().getElementError(nil, p4).message
				end), "\n\n"))), p3))
			end
			return if v1[1] then v1[1] else nil
		end
	end,
	makeGetAllQuery = function(p1, p2)
		-- upvalues: GetConfigFunction (copy)
		return function(p3, ...)
			-- upvalues: p1 (copy), GetConfigFunction (upval), p2 (copy)
			local v1 = p1(p3, ...)
			
			if #v1 == 0 then
				error(GetConfigFunction().getElementError(p2(p3, ...), p3))
			end
			return v1
		end
	end,
	makeFindQuery = function(p1)
		-- upvalues: WaitForFunction (copy), Object (copy)
		return function(Container, p2, p3, p4)
			-- upvalues: WaitForFunction (upval), p1 (copy), Object (upval)
			return WaitForFunction(function()
				-- upvalues: p1 (upval), Container (copy), p2 (copy), p3 (copy)
				return p1(Container, p2, p3)
			end, Object.assign({}, { container = Container }, p4))
		end
	end,
	buildQueries = function(Callback1, Callback, Callback2)
		-- upvalues: Array (copy), GetConfigFunction (copy), getMultipleElementsFoundError (copy), GetSuggestedQueryFunction (copy), String (copy), getSuggestionError (copy), Set (copy), WaitForFunction (copy), Object (copy)
		local function v41(p1, ...)
			-- upvalues: Callback1 (copy), Array (upval), GetConfigFunction (upval), getMultipleElementsFoundError (upval), Callback (copy)
			local v1 = Callback1(p1, ...)
			
			if #v1 > 1 then
				error(getMultipleElementsFoundError(("%s\n\nHere are the matching elements:\n\n%s"):format(tostring(Callback(p1, ...)), (Array.join(Array.map(v1, function(p2)
					-- upvalues: GetConfigFunction (upval)
					return GetConfigFunction().getElementError(nil, p2).message
				end), "\n\n"))), p1))
			end
			return if v1[1] then v1[1] else nil
		end
		
		local DebugInfo = debug.info(Callback1, "n")
		local v1 = "query"
		
		local function v44(Container, ...)
			-- upvalues: v41 (copy), GetConfigFunction (upval), GetSuggestedQueryFunction (upval), v1 (copy), String (upval), DebugInfo (copy), getSuggestionError (upval)
			local list = { ... }
			local v2 = v41(Container, ...)
			local T = if list[#list] == nil then {} else list[#list]
			local Suggest = if typeof(T) == "table" and T.suggest ~= nil then T.suggest else GetConfigFunction().throwSuggestions
			
			if v2 and Suggest then
				local v3 = GetSuggestedQueryFunction(v2, v1)
				
				if v3 ~= nil and not String.endsWith(DebugInfo, v3.queryName) then
					error(getSuggestionError(v3, Container))
				end
			end
			return v2
		end
		
		local function v45(p1, ...)
			-- upvalues: Callback1 (copy), GetConfigFunction (upval), Callback2 (copy)
			local v2 = Callback1(p1, ...)
			
			if #v2 == 0 then
				error(GetConfigFunction().getElementError(Callback2(p1, ...), p1))
			end
			return v2
		end
		
		local function v46(p1, ...)
			-- upvalues: v45 (copy), Array (upval), GetConfigFunction (upval), getMultipleElementsFoundError (upval), Callback (copy)
			local v2 = v45(p1, ...)
			
			if #v2 > 1 then
				error(getMultipleElementsFoundError(("%s\n\nHere are the matching elements:\n\n%s"):format(tostring(Callback(p1, ...)), (Array.join(Array.map(v2, function(p2)
					-- upvalues: GetConfigFunction (upval)
					return GetConfigFunction().getElementError(nil, p2).message
				end), "\n\n"))), p1))
			end
			return if v2[1] then v2[1] else nil
		end
		
		local DebugInfo1 = debug.info(Callback1, "n")
		local v2 = "get"
		
		local function v49(Container, ...)
			-- upvalues: v46 (copy), GetConfigFunction (upval), GetSuggestedQueryFunction (upval), v2 (copy), String (upval), DebugInfo1 (copy), getSuggestionError (upval)
			local list = { ... }
			local v3 = v46(Container, ...)
			local T = if list[#list] == nil then {} else list[#list]
			local Suggest = if typeof(T) == "table" and T.suggest ~= nil then T.suggest else GetConfigFunction().throwSuggestions
			
			if v3 and Suggest then
				local v4 = GetSuggestedQueryFunction(v3, v2)
				
				if v4 ~= nil and not String.endsWith(DebugInfo1, v4.queryName) then
					error(getSuggestionError(v4, Container))
				end
			end
			return v3
		end
		
		local Query = debug.info(Callback1, "n"):gsub("query", "get")
		local v3 = "getAll"
		
		local function v52(p1, ...)
			-- upvalues: v45 (copy), GetConfigFunction (upval), Array (upval), Set (upval), GetSuggestedQueryFunction (upval), v3 (copy), String (upval), Query (copy), getSuggestionError (upval)
			local list = { ... }
			local v4 = v45(p1, ...)
			local T = if list[#list] == nil then {} else list[#list]
			local ThrowSuggestions = if T.suggest == nil then GetConfigFunction().throwSuggestions else T.suggest
			
			if #v4 ~= 0 and ThrowSuggestions then
				local ConcatResult = Array.concat({}, Array.from(Set.new(Array.map(v4, function(p2)
					-- upvalues: GetSuggestedQueryFunction (upval), v3 (upval)
					local v5 = GetSuggestedQueryFunction(p2, v3)
					
					return if v5 == nil then v5 else v5.toString()
				end))))
				
				if #ConcatResult == 1 and not String.endsWith(Query, GetSuggestedQueryFunction(v4[1], v3).queryName) then
					error(getSuggestionError(ConcatResult[1], p1))
				end
			end
			return v4
		end
		
		local DebugInfo2 = debug.info(Callback1, "n")
		local v4 = "findAll"
		
		local function v55(p1, ...)
			-- upvalues: v45 (copy), GetConfigFunction (upval), Array (upval), Set (upval), GetSuggestedQueryFunction (upval), v4 (copy), String (upval), DebugInfo2 (copy), getSuggestionError (upval)
			local list = { ... }
			local v5 = v45(p1, ...)
			local T = if list[#list] == nil then {} else list[#list]
			local ThrowSuggestions = if T.suggest == nil then GetConfigFunction().throwSuggestions else T.suggest
			
			if #v5 ~= 0 and ThrowSuggestions then
				local ConcatResult = Array.concat({}, Array.from(Set.new(Array.map(v5, function(p2)
					-- upvalues: GetSuggestedQueryFunction (upval), v4 (upval)
					local v6 = GetSuggestedQueryFunction(p2, v4)
					
					return if v6 == nil then v6 else v6.toString()
				end))))
				
				if #ConcatResult == 1 and not String.endsWith(DebugInfo2, GetSuggestedQueryFunction(v5[1], v4).queryName) then
					error(getSuggestionError(ConcatResult[1], p1))
				end
			end
			return v5
		end
		
		local function v56(Container, p1, p2, p3)
			-- upvalues: WaitForFunction (upval), v55 (copy), Object (upval)
			return WaitForFunction(function()
				-- upvalues: v55 (upval), Container (copy), p1 (copy), p2 (copy)
				return v55(Container, p1, p2)
			end, Object.assign({}, { container = Container }, p3))
		end
		
		local DebugInfo3 = debug.info(Callback1, "n")
		local v5 = "find"
		
		local function v59(Container, ...)
			-- upvalues: v46 (copy), GetConfigFunction (upval), GetSuggestedQueryFunction (upval), v5 (copy), String (upval), DebugInfo3 (copy), getSuggestionError (upval)
			local list = { ... }
			local v6 = v46(Container, ...)
			local T = if list[#list] == nil then {} else list[#list]
			local Suggest = if typeof(T) == "table" and T.suggest ~= nil then T.suggest else GetConfigFunction().throwSuggestions
			
			if v6 and Suggest then
				local v7 = GetSuggestedQueryFunction(v6, v5)
				
				if v7 ~= nil and not String.endsWith(DebugInfo3, v7.queryName) then
					error(getSuggestionError(v7, Container))
				end
			end
			return v6
		end
		
		return v44, v52, v49, v56, function(Container, p1, p2, p3)
			-- upvalues: WaitForFunction (upval), v59 (copy), Object (upval)
			return WaitForFunction(function()
				-- upvalues: v59 (upval), Container (copy), p1 (copy), p2 (copy)
				return v59(Container, p1, p2)
			end, Object.assign({}, { container = Container }, p3))
		end
	end
}