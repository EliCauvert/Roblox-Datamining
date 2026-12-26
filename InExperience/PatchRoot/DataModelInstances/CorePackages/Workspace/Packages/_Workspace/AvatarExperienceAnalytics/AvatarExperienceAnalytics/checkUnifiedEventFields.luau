-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.7ms ]]

local UnifiedEventTypesModule = require(script.Parent.Generated.UnifiedEventTypes)

local function hasValidValue(p1, p2): boolean --[[ Line: 21 | Recovered 1 call inlined by the compiler ]]
	local ToEnumFunction = p1.toEnum
	
	if ToEnumFunction == nil then
		local LuauType = p1.luauType
		
		return LuauType == nil or type(p2) == LuauType
	else
		return type(p2) == "number" and ToEnumFunction(p2) ~= nil
	end
end

local function hasValidValues(p1): boolean
	-- upvalues: UnifiedEventTypesModule (copy), hasValidValue (copy)
	for i, PayloadKeyCheck in UnifiedEventTypesModule.PayloadKeyChecks do
		local v1 = p1[i]
		
		if v1 ~= nil then
			local HasValidValue: boolean = hasValidValue(PayloadKeyCheck, v1)
			if not HasValidValue then
				return false
			end
		end
	end
	return true
end

local function hasAll(p2, List): boolean
	for _, Value in List do
		if p2[Value] == nil then
			return false
		end
	end
	return true
end

local function hasAny(p3, List): boolean
	for _, Value in List do
		if p3[Value] ~= nil then
			return true
		end
	end
	return false
end

local function hasAction(p4, p5): boolean
	for _, Action in p4.actions do
		if Action == p5 then
			return true
		end
	end
	return false
end

local function matchesShape(p6, Action, p7): boolean
	local Flag = false
	
	for _, Action1 in p7.actions do
		if Action1 == Action then
			Flag = true
			break
		end
	end
	if Flag then
		local Flag1 = true
		
		for _, Value in p7.required do
			if p6[Value] == nil then
				Flag1 = false
				break
			end
		end
		if Flag1 then
			local Flag2 = false
			
			for _, Value1 in p7.forbidden do
				if p6[Value1] ~= nil then
					Flag2 = true
					break
				end
			end
			if not Flag2 then
				local AnyOf = p7.anyOf
				local Flag3 = true
				
				if AnyOf ~= nil then
					for _, Value2 in AnyOf do
						if p6[Value2] ~= nil then
							return true
						end
					end
					Flag3 = false
				end
				return Flag3
			end
		end
	end
	return false
end

return function(p8): boolean
	-- upvalues: hasValidValues (copy), UnifiedEventTypesModule (copy), matchesShape (copy)
	if not hasValidValues(p8) then
		return false
	end
	for _, PayloadShape in UnifiedEventTypesModule.PayloadShapes do
		if matchesShape(p8, p8.action, PayloadShape) then
			return true
		end
	end
	return false
end