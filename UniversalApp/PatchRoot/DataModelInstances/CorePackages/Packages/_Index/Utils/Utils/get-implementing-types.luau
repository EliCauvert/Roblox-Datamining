-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Parent = script.Parent.Parent
local LuauPolyfillModule = require(Parent.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local Boolean = LuauPolyfillModule.Boolean
local IsObjectTypeFunction = require(Parent.GraphQL).isObjectType

return {
	getImplementingTypes = function(Name, p1)
		-- upvalues: Boolean (copy), IsObjectTypeFunction (copy), Array (copy)
		local TypeMap = p1:getTypeMap()
		local Names = {}
		
		for _, Value in TypeMap do
			local GetResult = TypeMap:get((table.unpack(Value)))
			
			if Boolean.toJSBoolean(IsObjectTypeFunction(GetResult)) and Boolean.toJSBoolean(Array.find(GetResult:getInterfaces(), function(p2): boolean
				-- upvalues: Name (copy)
				return p2.name == Name
			end)) then
				table.insert(Names, GetResult.name)
			end
		end
		return Names
	end
}