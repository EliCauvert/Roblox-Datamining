local Parent = script:FindFirstAncestor("ServerConfiguredEvents").Parent
local HostFlagsModule = require(Parent.PlatformFlags.hostFlags)
local config = {
	collectionId = true,
	collectionPosition = true,
	contentType = true,
	id = true,
	itemPosition = true,
	itemsPerRow = true,
	rowNumber = true,
	totalNumberOfItems = true
}

local function _(p1)
	-- upvalues: config (copy)
	return config[p1]
end

return function(EntryIndexes, p1, CollectionId)
	-- upvalues: Parent (copy), HostFlagsModule (copy), config (copy)
	local DiscoveryEventErrorAnalyticsModule = require(Parent.DiscoveryAnalytics.Telemetry.DiscoveryEventErrorAnalytics)
	local HostFlagsModuleResult = HostFlagsModule()
	local t = {}
	
	for i, entryIndex in EntryIndexes do
		local v1 = if p1 then p1[entryIndex] else nil
		
		if v1 == nil then
			DiscoveryEventErrorAnalyticsModule.reportError("buildMetadataFields", "Entry was nil when building item metadataFields for collection", { entryIndex = entryIndex, collectionId = CollectionId })
			continue
		end
		for i1, value in v1 do
			if not config[i1] then
				if t[i1] == nil then
					t[i1] = {}
				end
				local Entry = t[i1]
				
				if HostFlagsModuleResult.FFlagUnifiedLoggingCoerceMetadataFieldValues then
					Entry[i] = tostring(value)
				else
					Entry[i] = value
				end
			end
		end
	end
	for i3 in t do
		for i2 = 1, #EntryIndexes do
			if t[i3][i2] == nil then
				t[i3][i2] = ""
			end
		end
	end
	local t1 = {}
	
	for i4, value1 in t do
		t1[`{i4}_arr`] = table.concat(value1, ",")
	end
	return t1
end