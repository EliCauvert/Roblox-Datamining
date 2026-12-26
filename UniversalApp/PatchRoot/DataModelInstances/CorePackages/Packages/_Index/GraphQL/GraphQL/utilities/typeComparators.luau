-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.7ms ]]

local Parent = script.Parent.Parent
local Array = require(Parent.Parent.LuauPolyfill).Array
local DefinitionModule = require(Parent.type.definition)
local IsInterfaceTypeFunction = DefinitionModule.isInterfaceType
local IsObjectTypeFunction = DefinitionModule.isObjectType
local IsListTypeFunction = DefinitionModule.isListType
local IsNonNullTypeFunction = DefinitionModule.isNonNullType
local IsAbstractTypeFunction = DefinitionModule.isAbstractType

local function isEqualType(OfType, OfType1)
	-- upvalues: IsNonNullTypeFunction (copy), isEqualType (copy), IsListTypeFunction (copy)
	if OfType == OfType1 then
		return true
	elseif IsNonNullTypeFunction(OfType) and IsNonNullTypeFunction(OfType1) then
		return isEqualType(OfType.ofType, OfType1.ofType)
	elseif IsListTypeFunction(OfType) and IsListTypeFunction(OfType1) then
		return isEqualType(OfType.ofType, OfType1.ofType)
	else
		return false
	end
end

local function isTypeSubTypeOf(p1, OfType, OfType1)
	-- upvalues: IsNonNullTypeFunction (copy), isTypeSubTypeOf (copy), IsListTypeFunction (copy), IsAbstractTypeFunction (copy), IsInterfaceTypeFunction (copy), IsObjectTypeFunction (copy)
	if OfType == OfType1 then
		return true
	elseif IsNonNullTypeFunction(OfType1) then
		if IsNonNullTypeFunction(OfType) then
			return isTypeSubTypeOf(p1, OfType.ofType, OfType1.ofType)
		else
			return false
		end
	elseif IsNonNullTypeFunction(OfType) then
		return isTypeSubTypeOf(p1, OfType.ofType, OfType1)
	elseif not IsListTypeFunction(OfType1) then
		return not IsListTypeFunction(OfType) and (IsAbstractTypeFunction(OfType1) and (if IsInterfaceTypeFunction(OfType) then p1:isSubType(OfType1, OfType) else IsObjectTypeFunction(OfType) and p1:isSubType(OfType1, OfType)))
	elseif IsListTypeFunction(OfType) then
		return isTypeSubTypeOf(p1, OfType.ofType, OfType1.ofType)
	else
		return false
	end
end

return {
	isEqualType = isEqualType,
	isTypeSubTypeOf = isTypeSubTypeOf,
	doTypesOverlap = function(p1, p2, p3)
		-- upvalues: IsAbstractTypeFunction (copy), Array (copy)
		if p2 == p3 then
			return true
		elseif IsAbstractTypeFunction(p2) then
			if IsAbstractTypeFunction(p3) then
				return Array.some(p1:getPossibleTypes(p2), function(p4)
					-- upvalues: p1 (copy), p3 (copy)
					return p1:isSubType(p3, p4)
				end)
			else
				return p1:isSubType(p2, p3)
			end
		elseif IsAbstractTypeFunction(p3) then
			return p1:isSubType(p3, p2)
		else
			return false
		end
	end
}