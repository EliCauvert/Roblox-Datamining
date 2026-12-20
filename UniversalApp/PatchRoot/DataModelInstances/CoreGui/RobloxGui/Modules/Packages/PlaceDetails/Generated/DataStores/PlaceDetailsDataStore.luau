local PlaceDetails = script:FindFirstAncestor("PlaceDetails")
local PlaceDetailsRequestsModule = require(PlaceDetails.Generated.PlaceDetailsRequests)

local function _(p1, p2)
	return if type(p1) == "table" then p1[p2] else nil
end

local _ = function(p1)
	return if type(p1) == "string" or type(p1) == "number" then tostring(p1) else nil
end

local _ = function(p1)
	return if type(p1) == "string" then p1 else nil
end

local function toRecord(Record)
	local Name = if type(Record) == "table" then Record.name else nil
	local UniverseId = if type(Record) == "table" then Record.universeId else nil
	
	return {
		name = if type(Name) == "string" then Name else nil,
		universeId = if type(UniverseId) == "string" or type(UniverseId) == "number" then tostring(UniverseId) else nil
	}
end

return require(PlaceDetails.Parent.Data.hostScopedEntityStore)({
	name = "PlaceDetails.PlaceDetails",
	resolver = {
		queueProcessDelaySec = 0.05,
		requestBatchSize = 50,
		shouldReplaceItems = true
	},
	fetchData = function(List)
		-- upvalues: PlaceDetailsRequestsModule (copy), toRecord (copy)
		local List1 = {}
		
		for i in List do
			table.insert(List1, i)
		end
		table.sort(List1)
		
		return (PlaceDetailsRequestsModule.GetPlaceDetails({ placeIds = List1 }):andThen(function(Result)
			-- upvalues: toRecord (upval)
			local t = {}
			
			if type(Result) ~= "table" then
				return t
			end
			for _, value in Result do
				if type(value) == "table" then
					local PlaceId = if type(value) == "table" then value.placeId else nil
					
					if type(PlaceId) == "number" then
						t[tostring(PlaceId)] = toRecord(value)
					end
				end
			end
			return t
		end))
	end
})