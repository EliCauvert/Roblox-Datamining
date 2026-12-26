-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local Parent = script:FindFirstAncestor("AvatarExperienceAnalytics").Parent
local FFlagAXUnifiedEventStrictPayloads = require(Parent.AvatarExperienceFlags).FFlagAXUnifiedEventStrictPayloads
local _ = require(Parent.UnifiedEventEnums)
local List = {
	{ protoKey = "sort", aliases = { "sortEnumValue" } },
	{
		protoKey = "filterSalesType",
		aliases = { "filterSalesTypeEnumValue" }
	},
	{
		protoKey = "filterCreators",
		aliases = { "filterCreatorsType", "filterCreatorsTypeEnumValue" }
	},
	{
		protoKey = "filterPrice",
		aliases = { "filterPriceEnumValue" }
	},
	{
		protoKey = "filterUnavailableItems",
		aliases = { "filterUnavailableItemsEnumValue" }
	}
}
local T = {}

for _, Value in List do
	for _, Alias in Value.aliases do
		T[Alias] = true
	end
end
return function(List1, p1)
	-- upvalues: FFlagAXUnifiedEventStrictPayloads (copy), T (copy), List (copy)
	local T1 = {}
	
	if List1 == nil then
		return T1
	end
	for i, Value in List1 do
		if FFlagAXUnifiedEventStrictPayloads and p1 and T[i] then
			T1[i] = Value
		end
		if not T[i] then
			T1[i] = Value
		end
	end
	for _, Value in List do
		if T1[Value.protoKey] == nil then
			for _, Alias in Value.aliases do
				if List1[Alias] ~= nil then
					T1[Value.protoKey] = List1[Alias]
					break
				end
			end
		end
	end
	return T1
end