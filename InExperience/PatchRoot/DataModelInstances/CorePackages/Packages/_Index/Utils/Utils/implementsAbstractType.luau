-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local Parent = script.Parent.Parent
local Boolean = require(Parent.LuauPolyfill).Boolean
local GraphQLModule = require(Parent.GraphQL)
local DoTypesOverlapFunction = GraphQLModule.doTypesOverlap
local IsCompositeTypeFunction = GraphQLModule.isCompositeType
local _ = require(script.Parent.types)

return {
	implementsAbstractType = function(p1, p2, p3)
		-- upvalues: Boolean (copy), IsCompositeTypeFunction (copy), DoTypesOverlapFunction (copy)
		if p3 == nil or p2 == nil then
			return false
		elseif p2 == p3 then
			return true
		else
			local ToJSBooleanFunction = Boolean.toJSBoolean
			local IsCompositeType = IsCompositeTypeFunction(p2)
			
			if ToJSBooleanFunction(if Boolean.toJSBoolean(IsCompositeType) then IsCompositeTypeFunction(p3) else IsCompositeType) then
				return DoTypesOverlapFunction(p1, p2, p3)
			else
				return false
			end
		end
	end
}