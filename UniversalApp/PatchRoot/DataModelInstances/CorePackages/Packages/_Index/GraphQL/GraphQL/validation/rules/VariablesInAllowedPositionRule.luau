-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.3ms ]]

local Parent = script.Parent.Parent.Parent
local InspectFunction = require(Parent.jsutils.inspect).inspect
local GraphQLError = require(Parent.error.GraphQLError).GraphQLError
local Kind = require(Parent.language.kinds).Kind
local IsNonNullTypeFunction = require(Parent.type.definition).isNonNullType
local Utilities = Parent.utilities
local TypeFromASTFunction = require(Utilities.typeFromAST).typeFromAST
local IsTypeSubTypeOfFunction = require(Utilities.typeComparators).isTypeSubTypeOf
local Callback = nil
local Module = {
	VariablesInAllowedPositionRule = function(p1)
		-- upvalues: TypeFromASTFunction (copy), Callback (ref), InspectFunction (copy), GraphQLError (copy)
		local T = {}
		
		return {
			OperationDefinition = {
				enter = function()
					-- upvalues: T (ref)
					T = {}
				end,
				leave = function(_, p2)
					-- upvalues: p1 (copy), T (ref), TypeFromASTFunction (upval), Callback (upval), InspectFunction (upval), GraphQLError (upval)
					for _, RecursiveVariableUsage in ipairs((p1:getRecursiveVariableUsages(p2))) do
						local Node = RecursiveVariableUsage.node
						local Type = RecursiveVariableUsage.type
						local DefaultValue = RecursiveVariableUsage.defaultValue
						local Value = Node.name.value
						local Entry = T[Value]
						
						if Entry and Type then
							local Schema = p1:getSchema()
							local TypeFromASTResult = TypeFromASTFunction(Schema, Entry.type)
							
							if TypeFromASTResult and not Callback(Schema, TypeFromASTResult, Entry.defaultValue, Type, DefaultValue) then
								p1:reportError(GraphQLError.new(("Variable \"$%s\" of type \"%s\" used in position expecting type \"%s\"."):format(Value, InspectFunction(TypeFromASTResult), (InspectFunction(Type))), { Entry, Node }))
							end
						end
					end
				end
			},
			VariableDefinition = function(_, p3)
				-- upvalues: T (ref)
				T[p3.variable.name.value] = p3
			end
		}
	end
}

Callback = function(Schema, p2, DefaultValue, Type, DefaultValue1)
	-- upvalues: IsNonNullTypeFunction (copy), Kind (copy), IsTypeSubTypeOfFunction (copy)
	if not IsNonNullTypeFunction(Type) or IsNonNullTypeFunction(p2) then
		return IsTypeSubTypeOfFunction(Schema, p2, Type)
	elseif DefaultValue ~= nil and DefaultValue.kind ~= Kind.NULL or DefaultValue1 ~= nil then
		return IsTypeSubTypeOfFunction(Schema, p2, Type.ofType)
	else
		return false
	end
end

return Module