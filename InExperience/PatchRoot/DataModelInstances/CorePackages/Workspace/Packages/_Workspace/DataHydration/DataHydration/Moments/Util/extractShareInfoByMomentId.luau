-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local _ = require(script:FindFirstAncestor("DataHydration").Moments.MomentsStoreTypes)

local function extractShareInfo(p1) --[[ Line: 13 | Recovered 1 call inlined by the compiler ]]
	local Stats = p1.stats
	
	return if Stats == nil or type(Stats.shareCount) ~= "number" then nil else {
		hasShared = false,
		shareCount = math.max(Stats.shareCount, 0)
	}
end

return function(List)
	-- upvalues: extractShareInfo (copy)
	local T = {}
	
	if List == nil then
		return T
	end
	for _, Value in List do
		local EntityId = Value.entityId or Value.id
		
		if EntityId ~= nil then
			local ExtractShareInfoResult = extractShareInfo(Value)
			
			if ExtractShareInfoResult ~= nil then
				T[EntityId] = ExtractShareInfoResult
			end
		end
	end
	return T
end