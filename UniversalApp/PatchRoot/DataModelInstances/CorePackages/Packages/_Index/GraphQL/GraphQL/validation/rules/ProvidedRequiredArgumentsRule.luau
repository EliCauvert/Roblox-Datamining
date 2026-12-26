-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.0ms ]]

local Parent = script.Parent.Parent.Parent
local Jsutils = Parent.jsutils
local LuauPolyfillModule = require(Parent.Parent.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local Object = LuauPolyfillModule.Object
local InspectFunction = require(Jsutils.inspect).inspect
local KeyMapFunction = require(Jsutils.keyMap).keyMap
local GraphQLError = require(Parent.error.GraphQLError).GraphQLError
local Language = Parent.language
local Kind = require(Language.kinds).Kind
local PrintFunction = require(Language.printer).print
local DefinitionModule = require(Parent.type.definition)
local IsTypeFunction = DefinitionModule.isType
local IsRequiredArgumentFunction = DefinitionModule.isRequiredArgument
local SpecifiedDirectives = require(Parent.type.directives).specifiedDirectives
local Module = {}

function Module.ProvidedRequiredArgumentsRule(p1)
	-- upvalues: Object (copy), Module (copy), KeyMapFunction (copy), IsRequiredArgumentFunction (copy), InspectFunction (copy), GraphQLError (copy)
	return Object.assign({}, Module.ProvidedRequiredArgumentsOnDirectivesRule(p1), {
		Field = {
			leave = function(_, p2): boolean?
				-- upvalues: p1 (copy), KeyMapFunction (upval), IsRequiredArgumentFunction (upval), InspectFunction (upval), GraphQLError (upval)
				local FieldDef = p1:getFieldDef()
				
				if not FieldDef then
					return false
				end
				local KeyMapResult = KeyMapFunction(p2.arguments or {}, function(p3)
					return p3.name.value
				end)
				
				for _, Arg in ipairs(FieldDef.args) do
					if not KeyMapResult[Arg.name] and IsRequiredArgumentFunction(Arg) then
						p1:reportError(GraphQLError.new(("Field \"%s\" argument \"%s\" of type \"%s\" is required, but it was not provided."):format(FieldDef.name, Arg.name, (InspectFunction(Arg.type))), p2))
					end
				end
			end
		}
	})
end

function Module.ProvidedRequiredArgumentsOnDirectivesRule(p2)
	-- upvalues: SpecifiedDirectives (copy), KeyMapFunction (copy), Array (copy), IsRequiredArgumentFunction (copy), Kind (copy), Object (copy), IsTypeFunction (copy), InspectFunction (copy), PrintFunction (copy), GraphQLError (copy)
	local T = {}
	local Schema = p2:getSchema()
	
	for _, Value in ipairs(if Schema then Schema:getDirectives() else SpecifiedDirectives) do
		T[Value.name] = KeyMapFunction(Array.filter(Value.args, IsRequiredArgumentFunction), function(p3)
			return p3.name
		end)
	end
	for _, Definition in ipairs(p2:getDocument().definitions) do
		if Definition.kind == Kind.DIRECTIVE_DEFINITION then
			T[Definition.name.value] = KeyMapFunction(Array.filter(Definition.arguments or {}, isRequiredArgumentNode), function(p3)
				return p3.name.value
			end)
		end
	end
	return {
		Directive = {
			leave = function(_, p3)
				-- upvalues: T (copy), KeyMapFunction (upval), Object (upval), IsTypeFunction (upval), InspectFunction (upval), PrintFunction (upval), p2 (copy), GraphQLError (upval)
				local Value = p3.name.value
				local Entry = T[Value]
				
				if Entry then
					local KeyMapResult = KeyMapFunction(p3.arguments or {}, function(p4)
						return p4.name.value
					end)
					
					for _, Value1 in ipairs(Object.keys(Entry)) do
						if not KeyMapResult[Value1] then
							local Type = Entry[Value1].type
							local InspectResult = IsTypeFunction(Type) and InspectFunction(Type) or PrintFunction(Type)
							p2:reportError(GraphQLError.new(("Directive \"@%s\" argument \"%s\" of type \"%s\" is required, but it was not provided."):format(Value, Value1, InspectResult), p3))
						end
					end
				end
			end
		}
	}
end

function isRequiredArgumentNode(p3): boolean
	-- upvalues: Kind (copy)
	return p3.type.kind == Kind.NON_NULL_TYPE and p3.defaultValue == nil
end

return Module