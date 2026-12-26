-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.2ms ]]

local Parent = script.Parent.Parent.Parent
local LuauPolyfillModule = require(Parent.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local Boolean = LuauPolyfillModule.Boolean
local Object = LuauPolyfillModule.Object
local Map = LuauPolyfillModule.Map
local _ = require(script.Parent["merge-typedefs_types"])
local Kind = require(Parent.GraphQL).Kind
local MergeTypeFunction = require(script.Parent.type).mergeType
local MergeEnumFunction = require(script.Parent.enum).mergeEnum
local MergeScalarFunction = require(script.Parent.scalar).mergeScalar
local MergeUnionFunction = require(script.Parent.union).mergeUnion
local MergeInputTypeFunction = require(script.Parent["input-type"]).mergeInputType
local MergeInterfaceFunction = require(script.Parent.interface).mergeInterface
local MergeDirectiveFunction = require(script.Parent.directives).mergeDirective
local MergeSchemaDefsFunction = require(script.Parent["schema-def"]).mergeSchemaDefs
local CollectCommentFunction = require(Parent.Utils).collectComment

return {
	schemaDefSymbol = "SCHEMA_DEF_SYMBOL",
	isNamedDefinitionNode = function(p1): boolean
		-- upvalues: Array (copy), Object (copy)
		return Array.indexOf(Object.keys(p1), "name") ~= -1
	end,
	mergeGraphQLNodes = function(List, p1)
		-- upvalues: Map (copy), Boolean (copy), Array (copy), Object (copy), CollectCommentFunction (copy), Kind (copy), MergeTypeFunction (copy), MergeEnumFunction (copy), MergeUnionFunction (copy), MergeScalarFunction (copy), MergeInputTypeFunction (copy), MergeInterfaceFunction (copy), MergeDirectiveFunction (copy), MergeSchemaDefsFunction (copy)
		local NewMap = Map.new()
		
		for _, Value in List do
			if not Boolean.toJSBoolean(Array.indexOf(Object.keys(Value), "name") ~= -1) then
				if Value.kind == Kind.SCHEMA_DEFINITION or Value.kind == Kind.SCHEMA_EXTENSION then
					NewMap:set("SCHEMA_DEF_SYMBOL", MergeSchemaDefsFunction(Value, NewMap:get("SCHEMA_DEF_SYMBOL"), p1))
				end
				continue
			end
			local Value1 = if typeof(Value.name) == "table" then Value.name.value else nil
			
			if p1 and Boolean.toJSBoolean(p1.commentDescriptions) then
				CollectCommentFunction(Value)
			end
			if Value1 ~= nil then
				if p1 and typeof(p1.exclusions) == "table" and Array.includes(p1.exclusions, Value1 .. ".*") or p1 and typeof(p1.exclusions) == "table" and Array.includes(p1.exclusions, Value1) then
					NewMap:delete(Value1)
				else
					local Kind1 = Value.kind
					
					if Kind1 == Kind.OBJECT_TYPE_DEFINITION or Kind1 == Kind.OBJECT_TYPE_EXTENSION then
						NewMap:set(Value1, MergeTypeFunction(Value, NewMap:get(Value1), p1))
					elseif Kind1 == Kind.ENUM_TYPE_DEFINITION or Kind1 == Kind.ENUM_TYPE_EXTENSION then
						NewMap:set(Value1, MergeEnumFunction(Value, NewMap:get(Value1), p1))
					elseif Kind1 == Kind.UNION_TYPE_DEFINITION or Kind1 == Kind.UNION_TYPE_EXTENSION then
						NewMap:set(Value1, MergeUnionFunction(Value, NewMap:get(Value1), p1))
					elseif Kind1 == Kind.SCALAR_TYPE_DEFINITION or Kind1 == Kind.SCALAR_TYPE_EXTENSION then
						NewMap:set(Value1, MergeScalarFunction(Value, NewMap:get(Value1), p1))
					elseif Kind1 == Kind.INPUT_OBJECT_TYPE_DEFINITION or Kind1 == Kind.INPUT_OBJECT_TYPE_EXTENSION then
						NewMap:set(Value1, MergeInputTypeFunction(Value, NewMap:get(Value1), p1))
					elseif Kind1 == Kind.INTERFACE_TYPE_DEFINITION or Kind1 == Kind.INTERFACE_TYPE_EXTENSION then
						NewMap:set(Value1, MergeInterfaceFunction(Value, NewMap:get(Value1), p1))
					elseif Kind1 == Kind.DIRECTIVE_DEFINITION then
						NewMap:set(Value1, MergeDirectiveFunction(Value, (NewMap:get(Value1))))
					end
				end
			end
		end
		return NewMap
	end
}