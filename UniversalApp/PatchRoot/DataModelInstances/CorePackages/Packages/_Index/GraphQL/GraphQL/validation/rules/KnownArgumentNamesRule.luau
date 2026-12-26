-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.3ms ]]

local Parent = script.Parent.Parent.Parent
local LuauPolyfillModule = require(Parent.Parent.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local Object = LuauPolyfillModule.Object
local GraphQLError = require(Parent.error.GraphQLError).GraphQLError
local Language = Parent.language
local Jsutils = Parent.jsutils
local DidYouMeanFunction = require(Jsutils.didYouMean).didYouMean
local SuggestionListFunction = require(Jsutils.suggestionList).suggestionList
local Kind = require(Language.kinds).Kind
local SpecifiedDirectives = require(Parent.type.directives).specifiedDirectives
local Module = {}

function Module.KnownArgumentNamesRule(p1)
	-- upvalues: Object (copy), Module (copy), Array (copy), SuggestionListFunction (copy), GraphQLError (copy), DidYouMeanFunction (copy)
	return Object.assign({}, Module.KnownArgumentNamesOnDirectivesRule(p1), {
		Argument = function(_, p2)
			-- upvalues: p1 (copy), Array (upval), SuggestionListFunction (upval), GraphQLError (upval), DidYouMeanFunction (upval)
			local Argument = p1:getArgument()
			local FieldDef = p1:getFieldDef()
			local ParentType = p1:getParentType()
			
			if not Argument and FieldDef and ParentType then
				local Value = p2.name.value
				local SuggestionListResult = SuggestionListFunction(Value, (Array.map(FieldDef.args, function(p3)
					return p3.name
				end)))
				p1:reportError(GraphQLError.new(("Unknown argument \"%s\" on field \"%s.%s\"."):format(Value, ParentType.name, FieldDef.name) .. DidYouMeanFunction(SuggestionListResult), p2))
			end
		end
	})
end

function Module.KnownArgumentNamesOnDirectivesRule(p1)
	-- upvalues: SpecifiedDirectives (copy), Array (copy), Kind (copy), SuggestionListFunction (copy), GraphQLError (copy), DidYouMeanFunction (copy)
	local MapResults = {}
	local Schema = p1:getSchema()
	
	for _, Value in ipairs(if Schema then Schema:getDirectives() else SpecifiedDirectives) do
		MapResults[Value.name] = Array.map(Value.args, function(p2)
			return p2.name
		end)
	end
	for _, Definition in ipairs(p1:getDocument().definitions) do
		if Definition.kind == Kind.DIRECTIVE_DEFINITION then
			MapResults[Definition.name.value] = Array.map(Definition.arguments or {}, function(p2)
				return p2.name.value
			end)
		end
	end
	return {
		Directive = function(_, p2): boolean
			-- upvalues: MapResults (copy), Array (upval), SuggestionListFunction (upval), p1 (copy), GraphQLError (upval), DidYouMeanFunction (upval)
			local Value = p2.name.value
			local MapResult = MapResults[Value]
			
			if p2.arguments and MapResult then
				for _, Argument in ipairs(p2.arguments) do
					local Value1 = Argument.name.value
					
					if Array.indexOf(MapResult, Value1) == -1 then
						p1:reportError(GraphQLError.new(("Unknown argument \"%s\" on directive \"@%s\"."):format(Value1, Value) .. DidYouMeanFunction((SuggestionListFunction(Value1, MapResult))), Argument))
					end
				end
			end
			return false
		end
	}
end

return Module