-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local Parent = script.Parent.Parent
local LuauPolyfillModule = require(Parent.LuauPolyfill)
local Boolean = LuauPolyfillModule.Boolean
local GraphQLModule = require(Parent.GraphQL)
local GetNamedTypeFunction = GraphQLModule.getNamedType
local IsObjectTypeFunction = GraphQLModule.isObjectType
local IsInputObjectTypeFunction = GraphQLModule.isInputObjectType
local _ = require(script.Parent.Interfaces)
local String = LuauPolyfillModule.String

return {
	forEachDefaultValue = function(p1, Callback)
		-- upvalues: String (copy), GetNamedTypeFunction (copy), Boolean (copy), IsObjectTypeFunction (copy), IsInputObjectTypeFunction (copy)
		local TypeMap = p1:getTypeMap()
		
		for _, Value in TypeMap do
			local GetResult = TypeMap:get(Value[1])
			
			if not String.startsWith(GetNamedTypeFunction(GetResult).name, "__") then
				if not Boolean.toJSBoolean(IsObjectTypeFunction(GetResult)) then
					if Boolean.toJSBoolean(IsInputObjectTypeFunction(GetResult)) then
						local Fields = GetResult:getFields()
						
						for _, Field1 in Fields do
							local GetResult1 = Fields:get(Field1[1])
							GetResult1.defaultValue = Callback(GetResult1.type, GetResult1.defaultValue)
						end
					end
					continue
				end
				local Fields = GetResult:getFields()
				
				for _, Field in Fields do
					for _, Arg in Fields:get(Field[1]).args do
						Arg.defaultValue = Callback(Arg.type, Arg.defaultValue)
					end
				end
			end
		end
	end
}