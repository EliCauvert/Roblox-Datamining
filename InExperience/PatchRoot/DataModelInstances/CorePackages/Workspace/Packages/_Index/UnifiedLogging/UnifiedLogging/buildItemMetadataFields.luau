-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.7ms ]]

local Parent = script:FindFirstAncestor("UnifiedLogging").Parent
local DiscoveryEventErrorLogger = require(Parent.DiscoveryUtils).DiscoveryEventErrorLogger
local FFlagUnifiedLoggingCoerceMetadataFieldValues = require(Parent.SharedFlags).FFlagUnifiedLoggingCoerceMetadataFieldValues
local Set = {
	collectionId = true,
	collectionPosition = true,
	contentType = true,
	id = true,
	itemPosition = true,
	itemsPerRow = true,
	rowNumber = true,
	totalNumberOfItems = true
}

local function shouldIgnoreKey(p1)
	-- upvalues: Set (copy)
	return Set[p1]
end

return function(EntryIndexes, p1, CollectionId)
	-- upvalues: Set (copy), FFlagUnifiedLoggingCoerceMetadataFieldValues (copy), DiscoveryEventErrorLogger (copy)
	local T = {}
	
	for i, EntryIndex in EntryIndexes do
		local v1 = p1 and p1[EntryIndex] or nil
		
		if v1 == nil then
			DiscoveryEventErrorLogger.reportError("buildMetadataFields", "Entry was nil when building item metadataFields for collection", { entryIndex = EntryIndex, collectionId = CollectionId })
			continue
		end
		for i1, Value in v1 do
			if not Set[i1] then
				if T[i1] == nil then
					T[i1] = {}
				end
				local Entry = T[i1]
				
				if FFlagUnifiedLoggingCoerceMetadataFieldValues then
					Entry[i] = tostring(Value)
				else
					Entry[i] = Value
				end
			end
		end
	end
	for i2, _ in T do
		for i = 1, #EntryIndexes do
			if T[i2][i] == nil then
				T[i2][i] = ""
			end
		end
	end
	local T1 = {}
	
	for i, Value in T do
		T1[`{i}_arr`] = table.concat(Value, ",")
	end
	return T1
end