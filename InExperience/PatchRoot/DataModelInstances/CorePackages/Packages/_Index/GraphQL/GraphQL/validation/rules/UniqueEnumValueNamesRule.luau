-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local Parent = script.Parent.Parent.Parent
local Map = require(Parent.Parent.LuauPolyfill).Map
local GraphQLError = require(Parent.error.GraphQLError).GraphQLError
local IsEnumTypeFunction = require(Parent.type.definition).isEnumType

return {
	UniqueEnumValueNamesRule = function(p1)
		-- upvalues: Map (copy), IsEnumTypeFunction (copy), GraphQLError (copy)
		local Schema = p1:getSchema()
		local TypeMap = Schema and Schema:getTypeMap() or Map.new()
		local T = {}
		
		local function checkValueUniqueness(_, p2): boolean
			-- upvalues: T (copy), TypeMap (copy), IsEnumTypeFunction (upval), p1 (copy), GraphQLError (upval)
			local Value = p2.name.value
			
			if not T[Value] then
				T[Value] = {}
			end
			local Entry = T[Value]
			
			for _, Value2 in ipairs(p2.values or {}) do
				local Value1 = Value2.name.value
				local GetResult = TypeMap:get(Value)
				
				if IsEnumTypeFunction(GetResult) and GetResult:getValue(Value1) then
					p1:reportError(GraphQLError.new(("Enum value \"%s.%s\" already exists in the schema. It cannot also be defined in this type extension."):format(Value, Value1), Value2.name))
				elseif Entry[Value1] then
					p1:reportError(GraphQLError.new(("Enum value \"%s.%s\" can only be defined once."):format(Value, Value1), { Entry[Value1], Value2.name }))
				else
					Entry[Value1] = Value2.name
				end
			end
			return false
		end
		
		return {
			EnumTypeDefinition = checkValueUniqueness,
			EnumTypeExtension = checkValueUniqueness
		}
	end
}