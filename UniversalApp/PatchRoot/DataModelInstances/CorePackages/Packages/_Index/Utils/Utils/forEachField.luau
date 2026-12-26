-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local Parent = script.Parent.Parent
local LuauPolyfillModule = require(Parent.LuauPolyfill)
local GraphQLModule = require(Parent.GraphQL)
local GetNamedTypeFunction = GraphQLModule.getNamedType
local IsObjectTypeFunction = GraphQLModule.isObjectType
local _ = require(script.Parent.Interfaces)
local String = LuauPolyfillModule.String

return {
	forEachField = function(p1, Callback: (any, any, any) -> ())
		-- upvalues: String (copy), GetNamedTypeFunction (copy), IsObjectTypeFunction (copy)
		local TypeMap = p1:getTypeMap()
		
		for _, Value in TypeMap do
			local v1 = Value[1]
			local GetResult = TypeMap:get(v1)
			
			if not String.startsWith(GetNamedTypeFunction(GetResult).name, "__") and IsObjectTypeFunction(GetResult) then
				local Fields = GetResult:getFields()
				
				for _, Field in Fields do
					local v2 = Field[1]
					Callback(Fields:get(v2), v1, v2)
				end
			end
		end
	end
}