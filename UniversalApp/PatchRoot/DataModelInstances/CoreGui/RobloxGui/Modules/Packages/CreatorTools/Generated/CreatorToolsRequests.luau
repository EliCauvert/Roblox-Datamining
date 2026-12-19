local SendRequestFunction = require(script:FindFirstAncestor("CreatorTools").Parent.HttpClient.buildRequest).sendRequest

local function _(ValueType)
	return function(p1)
		-- upvalues: ValueType (copy)
		return if type(p1) == ValueType then if p1 == p1 then nil else "unexpected NaN value" else `{ValueType} expected, got {typeof(p1)}`
	end
end

local v1 = "string"

local function v2(p1)
	-- upvalues: v1 (copy)
	return if type(p1) == v1 then if p1 == p1 then nil else "unexpected NaN value" else `{v1} expected, got {typeof(p1)}`
end

local v2 = "boolean"

local function v4(p1)
	-- upvalues: v2 (copy)
	return if type(p1) == v2 then if p1 == p1 then nil else "unexpected NaN value" else `{v2} expected, got {typeof(p1)}`
end

local _ = function(Callback, Callback1)
	return function(List): string?
		-- upvalues: Callback (copy), Callback1 (copy)
		if type(List) ~= "table" then
			return `table expected, got {typeof(List)}`
		end
		local CallbackResult = nil
		local CallbackResult1 = nil
		for i, value in List do
			CallbackResult1 = Callback(i)
			
			if CallbackResult1 ~= nil then
				return `bad key {tostring(i)}:\n\t{CallbackResult1}`
			end
			CallbackResult = Callback1(value)
			
			if CallbackResult ~= nil then
				return `bad value for key {tostring(i)}:\n\t{CallbackResult}`
			end
		end
		return nil
	end
end

local _ = function(p1)
	return function(p2): string?
		-- upvalues: p1 (copy)
		if type(p2) ~= "table" then
			return `table expected, got {typeof(p2)}`
		end
		local CheckResult = nil
		for _, value in p1 do
			CheckResult = value.check(p2[value.name])
			
			if CheckResult ~= nil then
				return `[interface] bad value for {value.name}:\n\t{CheckResult}`
			end
		end
		return nil
	end
end

local list = {
	{
		name = "permissions",
		check = function(List): string?
			-- upvalues: v2 (copy), v4 (copy)
			if type(List) ~= "table" then
				return `table expected, got {typeof(List)}`
			end
			local CallbackResult = nil
			local CallbackResult1 = nil
			for i, value in List do
				CallbackResult1 = v2(i)
				
				if CallbackResult1 ~= nil then
					return `bad key {tostring(i)}:\n\t{CallbackResult1}`
				end
				CallbackResult = v4(value)
				
				if CallbackResult ~= nil then
					return `bad value for key {tostring(i)}:\n\t{CallbackResult}`
				end
			end
			return nil
		end
	}
}

local function v8(p3): string?
	-- upvalues: list (copy)
	if type(p3) ~= "table" then
		return `table expected, got {typeof(p3)}`
	end
	local CheckResult = nil
	for _, value in list do
		CheckResult = value.check(p3[value.name])
		
		if CheckResult ~= nil then
			return `[interface] bad value for {value.name}:\n\t{CheckResult}`
		end
	end
	return nil
end

local config = {
	GetCreatorEligibility = {
		analyticsKey = "creator-eligibility.get",
		base = "apis",
		from = "modules/app-common/data-hydration/src/CreatorEligibility/fetchCreatorEligibility.lua:19-35",
		method = "GET",
		name = "GetCreatorEligibility",
		path = "/core-content/v1/creator-eligibility/{userId}",
		userScoped = true
	},
	GetCreatorGroups = {
		analyticsKey = "creator-home.groups",
		base = "apis",
		from = "modules/app-common/data-hydration/src/CreatorGroups/fetchCreatorGroups.lua:17-30",
		method = "GET",
		name = "GetCreatorGroups",
		path = "/creator-home-api/v1/groups",
		query = { surface = { field = "surface", kind = "field" } }
	},
	GetPlaceMedia = {
		analyticsKey = "place-media.get",
		base = "develop",
		from = "modules/app-common/data-hydration/src/PlaceMedia/fetchPlaceMedia.lua:17-36",
		method = "GET",
		name = "GetPlaceMedia",
		path = "/v1/places/{placeId}/media"
	},
	GetUniversePermissions = {
		analyticsKey = "groups.universe-permissions",
		base = "groups",
		from = "modules/app-common/data-hydration/src/GamePermissions/fetchGamePermissions.lua:38-50",
		method = "GET",
		name = "GetUniversePermissions",
		path = "/v2/universes/{universeId}/permissions/resolved"
	}
}
local CreatorToolsRequestsModule = { definitions = table.freeze(config) }

local function decodeGetCreatorEligibility(p4)
	return p4
end

local function decodeGetCreatorGroups(p4)
	return p4
end

local function decodeGetPlaceMedia(p4)
	return p4
end

local function decodeGetUniversePermissions(p4)
	-- upvalues: CreatorToolsRequestsModule (copy)
	local CheckGetUniversePermissionsResult, CheckGetUniversePermissionsResult2 = CreatorToolsRequestsModule.checkGetUniversePermissions(p4)
	
	if not CheckGetUniversePermissionsResult then
		error(`GetUniversePermissions response: {CheckGetUniversePermissionsResult2}`)
	end
	return p4
end

function CreatorToolsRequestsModule.GetCreatorEligibility(p4, p5)
	-- upvalues: SendRequestFunction (copy), config (copy), decodeGetCreatorEligibility (copy)
	return SendRequestFunction(config.GetCreatorEligibility, p4, { decode = p5 or decodeGetCreatorEligibility })
end

function CreatorToolsRequestsModule.GetCreatorGroups(p4, p5)
	-- upvalues: SendRequestFunction (copy), config (copy), decodeGetCreatorGroups (copy)
	return SendRequestFunction(config.GetCreatorGroups, p4, { decode = p5 or decodeGetCreatorGroups })
end

function CreatorToolsRequestsModule.GetPlaceMedia(p4, p5)
	-- upvalues: SendRequestFunction (copy), config (copy), decodeGetPlaceMedia (copy)
	return SendRequestFunction(config.GetPlaceMedia, p4, { decode = p5 or decodeGetPlaceMedia })
end

function CreatorToolsRequestsModule.GetUniversePermissions(p4, p5)
	-- upvalues: SendRequestFunction (copy), config (copy), decodeGetUniversePermissions (copy)
	return SendRequestFunction(config.GetUniversePermissions, p4, { decode = p5 or decodeGetUniversePermissions })
end

function CreatorToolsRequestsModule.checkGetUniversePermissions(p4)
	-- upvalues: v8 (copy)
	local v3 = v8(p4)
	
	return v3 == nil, v3
end

return CreatorToolsRequestsModule