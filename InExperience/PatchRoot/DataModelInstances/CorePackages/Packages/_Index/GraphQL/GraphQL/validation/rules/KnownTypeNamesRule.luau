-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.4ms ]]

local Parent = script.Parent.Parent.Parent
local Jsutils = Parent.jsutils
local LuauPolyfillModule = require(Parent.Parent.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local Map = LuauPolyfillModule.Map
local Object = LuauPolyfillModule.Object
local DidYouMeanFunction = require(Jsutils.didYouMean).didYouMean
local SuggestionListFunction = require(Jsutils.suggestionList).suggestionList
local GraphQLError = require(Parent.error.GraphQLError).GraphQLError
local PredicatesModule = require(Parent.language.predicates)
local IsTypeDefinitionNodeFunction = PredicatesModule.isTypeDefinitionNode
local IsTypeSystemDefinitionNodeFunction = PredicatesModule.isTypeSystemDefinitionNode
local IsTypeSystemExtensionNodeFunction = PredicatesModule.isTypeSystemExtensionNode
local Type = Parent.type
local SpecifiedScalarTypes = require(Type.scalars).specifiedScalarTypes
local IntrospectionTypes = require(Type.introspection).introspectionTypes
local MapResult = nil
local Callback1 = nil
local Callback = nil
local Module = {
	KnownTypeNamesRule = function(p1)
		-- upvalues: Map (copy), IsTypeDefinitionNodeFunction (copy), Array (copy), Object (copy), Callback (ref), Callback1 (ref), SuggestionListFunction (copy), MapResult (ref), GraphQLError (copy), DidYouMeanFunction (copy)
		local Schema = p1:getSchema()
		local NewMap = Map.new()
		
		if Schema then
			NewMap = Schema:getTypeMap()
		end
		local T = {}
		
		for _, Definition in ipairs(p1:getDocument().definitions) do
			if IsTypeDefinitionNodeFunction(Definition) then
				T[Definition.name.value] = true
			end
		end
		local ConcatResult = Array.concat(NewMap:keys(), Object.keys(T))
		
		return {
			NamedType = function(_, p2, _, p3, _, Entry)
				-- upvalues: NewMap (ref), T (copy), Callback (upval), Callback1 (upval), SuggestionListFunction (upval), Array (upval), MapResult (upval), ConcatResult (copy), p1 (copy), GraphQLError (upval), DidYouMeanFunction (upval)
				local Value = p2.name.value
				
				if not NewMap:get(Value) and not T[Value] then
					local Entry1 = Entry[3] or p3
					local CallbackResult = Entry1 ~= nil and Callback(Entry1)
					
					if CallbackResult and Callback1(Value) then return end
					local SuggestionListResult = SuggestionListFunction(Value, CallbackResult and Array.concat(MapResult, ConcatResult) or ConcatResult)
					p1:reportError(GraphQLError.new(("Unknown type \"%s\"."):format(Value) .. DidYouMeanFunction(SuggestionListResult), p2))
				end
			end
		}
	end
}
MapResult = Array.map(Array.concat(SpecifiedScalarTypes, IntrospectionTypes), function(p2)
	return p2.name
end)

Callback1 = function(p2): boolean
	-- upvalues: Array (copy), MapResult (ref)
	return Array.indexOf(MapResult, p2) ~= -1
end

Callback = function(p2)
	-- upvalues: Array (copy), IsTypeSystemDefinitionNodeFunction (copy), IsTypeSystemExtensionNodeFunction (copy)
	return not Array.isArray(p2) and (IsTypeSystemDefinitionNodeFunction(p2) or IsTypeSystemExtensionNodeFunction(p2))
end

return Module