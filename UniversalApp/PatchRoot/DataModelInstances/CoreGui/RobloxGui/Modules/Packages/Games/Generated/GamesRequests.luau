local SendRequestFunction = require(script:FindFirstAncestor("Games").Parent.HttpClient.buildRequest).sendRequest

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

local v2 = "number"

local function Check(p1)
	-- upvalues: v2 (copy)
	return if type(p1) == v2 then if p1 == p1 then nil else "unexpected NaN value" else `{v2} expected, got {typeof(p1)}`
end

local v3 = "boolean"

local function Check1(p1)
	-- upvalues: v3 (copy)
	return if type(p1) == v3 then if p1 == p1 then nil else "unexpected NaN value" else `{v3} expected, got {typeof(p1)}`
end

local _ = function(Callback)
	return function(p1)
		-- upvalues: Callback (copy)
		if p1 == nil then
			return nil
		else
			local CallbackResult = Callback(p1)
			
			return if CallbackResult == nil then nil else `(optional) {CallbackResult}`
		end
	end
end

local _ = function(p1)
	return function(p2): string?
		-- upvalues: p1 (copy)
		for _, value in p1 do
			if value(p2) == nil then
				return nil
			end
		end
		return "bad type for union"
	end
end

local _ = function(Callback)
	return function(List): string?
		-- upvalues: Callback (copy)
		if type(List) ~= "table" then
			return `[array] table expected, got {typeof(List)}`
		end
		local Count = 0
		while List[Count + 1] ~= nil do
			Count += 1
		end
		for i in List do
			if type(i) ~= "number" then
				return `[array] bad key {tostring(i)}:\n\tnumber expected, got {typeof(i)}`
			end
			if i % 1 ~= 0 then
				return `[array] bad key {tostring(i)}:\n\tinteger expected, got {i}`
			elseif i < 1 or Count < i then
				return `[array] key {tostring(i)} must be sequential`
			end
		end
		local CallbackResult = nil
		for i1, value in List do
			CallbackResult = Callback(value)
			
			if CallbackResult ~= nil then
				return `[array] bad value for key {tostring(i1)}:\n\t{CallbackResult}`
			end
		end
		return nil
	end
end

local _ = function(p2)
	return function(p3): string?
		-- upvalues: p2 (copy)
		if type(p3) ~= "table" then
			return `table expected, got {typeof(p3)}`
		end
		local CheckResult = nil
		for _, value in p2 do
			CheckResult = value.check(p3[value.name])
			
			if CheckResult ~= nil then
				return `[interface] bad value for {value.name}:\n\t{CheckResult}`
			end
		end
		return nil
	end
end

local list = {
	{
		name = "displayName",
		check = function(p4)
			-- upvalues: v2 (copy)
			if p4 == nil then
				return nil
			else
				local CallbackResult = v2(p4)
				
				return if CallbackResult == nil then nil else `(optional) {CallbackResult}`
			end
		end
	},
	{
		name = "displayNameWithHeaderShort",
		check = function(p4)
			-- upvalues: v2 (copy)
			if p4 == nil then
				return nil
			else
				local CallbackResult = v2(p4)
				
				return if CallbackResult == nil then nil else `(optional) {CallbackResult}`
			end
		end
	},
	{
		name = "igrsRating",
		check = function(p4)
			-- upvalues: v2 (copy)
			if p4 == nil then
				return nil
			else
				local CallbackResult = v2(p4)
				
				return if CallbackResult == nil then nil else `(optional) {CallbackResult}`
			end
		end
	},
	{
		name = "igrsRatingDisplayMessage",
		check = function(p4)
			-- upvalues: v2 (copy)
			if p4 == nil then
				return nil
			else
				local CallbackResult = v2(p4)
				
				return if CallbackResult == nil then nil else `(optional) {CallbackResult}`
			end
		end
	},
	{
		name = "minimumAgeDisplay",
		check = function(p4)
			-- upvalues: v2 (copy)
			if p4 == nil then
				return nil
			else
				local CallbackResult = v2(p4)
				
				return if CallbackResult == nil then nil else `(optional) {CallbackResult}`
			end
		end
	},
	{
		name = "contentMaturity",
		check = function(p4)
			-- upvalues: v2 (copy)
			if p4 == nil then
				return nil
			else
				local CallbackResult = v2(p4)
				
				return if CallbackResult == nil then nil else `(optional) {CallbackResult}`
			end
		end
	}
}

local function v12(p4): string?
	-- upvalues: list (copy)
	if type(p4) ~= "table" then
		return `table expected, got {typeof(p4)}`
	end
	local CheckResult = nil
	for _, value in list do
		CheckResult = value.check(p4[value.name])
		
		if CheckResult ~= nil then
			return `[interface] bad value for {value.name}:\n\t{CheckResult}`
		end
	end
	return nil
end

local list1 = {
	{
		name = "ageRecommendation",
		check = function(p5)
			-- upvalues: v12 (copy)
			if p5 == nil then
				return nil
			else
				local CallbackResult = v12(p5)
				
				return if CallbackResult == nil then nil else `(optional) {CallbackResult}`
			end
		end
	}
}
local list2 = {
	{
		name = "summary",
		check = function(p5): string?
			-- upvalues: list1 (copy)
			if type(p5) ~= "table" then
				return `table expected, got {typeof(p5)}`
			end
			local CheckResult = nil
			for _, value in list1 do
				CheckResult = value.check(p5[value.name])
				
				if CheckResult ~= nil then
					return `[interface] bad value for {value.name}:\n\t{CheckResult}`
				end
			end
			return nil
		end
	}
}
local list3 = {
	{
		name = "ageRecommendationDetails",
		check = function(p6): string?
			-- upvalues: list2 (copy)
			if type(p6) ~= "table" then
				return `table expected, got {typeof(p6)}`
			end
			local CheckResult = nil
			for _, value in list2 do
				CheckResult = value.check(p6[value.name])
				
				if CheckResult ~= nil then
					return `[interface] bad value for {value.name}:\n\t{CheckResult}`
				end
			end
			return nil
		end
	}
}

local function v16(p7): string?
	-- upvalues: list3 (copy)
	if type(p7) ~= "table" then
		return `table expected, got {typeof(p7)}`
	end
	local CheckResult = nil
	for _, value in list3 do
		CheckResult = value.check(p7[value.name])
		
		if CheckResult ~= nil then
			return `[interface] bad value for {value.name}:\n\t{CheckResult}`
		end
	end
	return nil
end

local list4 = {
	{
		name = "id",
		check = function(p8)
			-- upvalues: Check (copy)
			if p8 == nil then
				return nil
			else
				local CallbackResult = Check(p8)
				
				return if CallbackResult == nil then nil else `(optional) {CallbackResult}`
			end
		end
	},
	{
		name = "name",
		check = function(p8)
			-- upvalues: v2 (copy)
			if p8 == nil then
				return nil
			else
				local CallbackResult = v2(p8)
				
				return if CallbackResult == nil then nil else `(optional) {CallbackResult}`
			end
		end
	},
	{
		name = "type",
		check = function(p8)
			-- upvalues: v2 (copy)
			if p8 == nil then
				return nil
			else
				local CallbackResult = v2(p8)
				
				return if CallbackResult == nil then nil else `(optional) {CallbackResult}`
			end
		end
	},
	{
		name = "hasVerifiedBadge",
		check = function(p8)
			-- upvalues: Check1 (copy)
			if p8 == nil then
				return nil
			else
				local CallbackResult = Check1(p8)
				
				return if CallbackResult == nil then nil else `(optional) {CallbackResult}`
			end
		end
	}
}

local function v18(p8): string?
	-- upvalues: list4 (copy)
	if type(p8) ~= "table" then
		return `table expected, got {typeof(p8)}`
	end
	local CheckResult = nil
	for _, value in list4 do
		CheckResult = value.check(p8[value.name])
		
		if CheckResult ~= nil then
			return `[interface] bad value for {value.name}:\n\t{CheckResult}`
		end
	end
	return nil
end

local list5 = {
	{ name = "id", check = Check },
	{ name = "rootPlaceId", check = Check },
	{
		name = "name",
		check = function(p9)
			-- upvalues: v2 (copy)
			if p9 == nil then
				return nil
			else
				local CallbackResult = v2(p9)
				
				return if CallbackResult == nil then nil else `(optional) {CallbackResult}`
			end
		end
	},
	{
		name = "description",
		check = function(p9)
			-- upvalues: v2 (copy)
			if p9 == nil then
				return nil
			else
				local CallbackResult = v2(p9)
				
				return if CallbackResult == nil then nil else `(optional) {CallbackResult}`
			end
		end
	},
	{
		name = "creator",
		check = function(p9)
			-- upvalues: v18 (copy)
			if p9 == nil then
				return nil
			else
				local CallbackResult = v18(p9)
				
				return if CallbackResult == nil then nil else `(optional) {CallbackResult}`
			end
		end
	},
	{
		name = "visits",
		check = function(p9)
			-- upvalues: Check (copy)
			if p9 == nil then
				return nil
			else
				local CallbackResult = Check(p9)
				
				return if CallbackResult == nil then nil else `(optional) {CallbackResult}`
			end
		end
	},
	{
		name = "playing",
		check = function(p9)
			-- upvalues: Check (copy)
			if p9 == nil then
				return nil
			else
				local CallbackResult = Check(p9)
				
				return if CallbackResult == nil then nil else `(optional) {CallbackResult}`
			end
		end
	},
	{
		name = "maxPlayers",
		check = function(p9)
			-- upvalues: Check (copy)
			if p9 == nil then
				return nil
			else
				local CallbackResult = Check(p9)
				
				return if CallbackResult == nil then nil else `(optional) {CallbackResult}`
			end
		end
	},
	{
		name = "created",
		check = function(p9)
			-- upvalues: v2 (copy)
			if p9 == nil then
				return nil
			else
				local CallbackResult = v2(p9)
				
				return if CallbackResult == nil then nil else `(optional) {CallbackResult}`
			end
		end
	},
	{
		name = "updated",
		check = function(p9)
			-- upvalues: v2 (copy)
			if p9 == nil then
				return nil
			else
				local CallbackResult = v2(p9)
				
				return if CallbackResult == nil then nil else `(optional) {CallbackResult}`
			end
		end
	},
	{
		name = "favoritedCount",
		check = function(p9)
			-- upvalues: Check (copy)
			if p9 == nil then
				return nil
			else
				local CallbackResult = Check(p9)
				
				return if CallbackResult == nil then nil else `(optional) {CallbackResult}`
			end
		end
	},
	{
		name = "genre_l1",
		check = function(p9)
			-- upvalues: v2 (copy)
			if p9 == nil then
				return nil
			else
				local CallbackResult = v2(p9)
				
				return if CallbackResult == nil then nil else `(optional) {CallbackResult}`
			end
		end
	},
	{
		name = "genre_l2",
		check = function(p9)
			-- upvalues: v2 (copy)
			if p9 == nil then
				return nil
			else
				local CallbackResult = v2(p9)
				
				return if CallbackResult == nil then nil else `(optional) {CallbackResult}`
			end
		end
	},
	{
		name = "canonicalUrlPath",
		check = function(p9)
			-- upvalues: v2 (copy)
			if p9 == nil then
				return nil
			else
				local CallbackResult = v2(p9)
				
				return if CallbackResult == nil then nil else `(optional) {CallbackResult}`
			end
		end
	},
	{
		name = "isOfficiallyLicensed",
		check = function(p9)
			-- upvalues: Check1 (copy)
			if p9 == nil then
				return nil
			else
				local CallbackResult = Check1(p9)
				
				return if CallbackResult == nil then nil else `(optional) {CallbackResult}`
			end
		end
	},
	{
		name = "isCommunityLicensed",
		check = function(p9)
			-- upvalues: Check1 (copy)
			if p9 == nil then
				return nil
			else
				local CallbackResult = Check1(p9)
				
				return if CallbackResult == nil then nil else `(optional) {CallbackResult}`
			end
		end
	},
	{
		name = "playerCount",
		check = function(p9)
			-- upvalues: Check (copy)
			if p9 == nil then
				return nil
			else
				local CallbackResult = Check(p9)
				
				return if CallbackResult == nil then nil else `(optional) {CallbackResult}`
			end
		end
	},
	{
		name = "totalUpVotes",
		check = function(p9)
			-- upvalues: v2 (copy)
			if p9 == nil then
				return nil
			else
				local CallbackResult = v2(p9)
				
				return if CallbackResult == nil then nil else `(optional) {CallbackResult}`
			end
		end
	},
	{
		name = "totalDownVotes",
		check = function(p9)
			-- upvalues: v2 (copy)
			if p9 == nil then
				return nil
			else
				local CallbackResult = v2(p9)
				
				return if CallbackResult == nil then nil else `(optional) {CallbackResult}`
			end
		end
	}
}

local function v20(p9): string?
	-- upvalues: list5 (copy)
	if type(p9) ~= "table" then
		return `table expected, got {typeof(p9)}`
	end
	local CheckResult = nil
	for _, value in list5 do
		CheckResult = value.check(p9[value.name])
		
		if CheckResult ~= nil then
			return `[interface] bad value for {value.name}:\n\t{CheckResult}`
		end
	end
	return nil
end

local list6 = {
	{
		name = "data",
		check = function(List): string?
			-- upvalues: v20 (copy)
			if type(List) ~= "table" then
				return `[array] table expected, got {typeof(List)}`
			end
			local Count = 0
			while List[Count + 1] ~= nil do
				Count += 1
			end
			for i in List do
				if type(i) ~= "number" then
					return `[array] bad key {tostring(i)}:\n\tnumber expected, got {typeof(i)}`
				end
				if i % 1 ~= 0 then
					return `[array] bad key {tostring(i)}:\n\tinteger expected, got {i}`
				elseif i < 1 or Count < i then
					return `[array] key {tostring(i)} must be sequential`
				end
			end
			local CallbackResult = nil
			for i1, value in List do
				CallbackResult = v20(value)
				
				if CallbackResult ~= nil then
					return `[array] bad value for key {tostring(i1)}:\n\t{CallbackResult}`
				end
			end
			return nil
		end
	}
}

local function v22(p10): string?
	-- upvalues: list6 (copy)
	if type(p10) ~= "table" then
		return `table expected, got {typeof(p10)}`
	end
	local CheckResult = nil
	for _, value in list6 do
		CheckResult = value.check(p10[value.name])
		
		if CheckResult ~= nil then
			return `[interface] bad value for {value.name}:\n\t{CheckResult}`
		end
	end
	return nil
end

local list7 = { Check, v2 }

local function v24(p11): string?
	-- upvalues: list7 (copy)
	for _, value in list7 do
		if value(p11) == nil then
			return nil
		end
	end
	return "bad type for union"
end

local list8 = { Check, v2 }

local function v26(p12): string?
	-- upvalues: list8 (copy)
	for _, value in list8 do
		if value(p12) == nil then
			return nil
		end
	end
	return "bad type for union"
end

local list9 = {
	{
		name = "imageId",
		check = function(p13)
			-- upvalues: v24 (copy)
			if p13 == nil then
				return nil
			else
				local CallbackResult = v24(p13)
				
				return if CallbackResult == nil then nil else `(optional) {CallbackResult}`
			end
		end
	},
	{
		name = "assetTypeId",
		check = function(p13)
			-- upvalues: Check (copy)
			if p13 == nil then
				return nil
			else
				local CallbackResult = Check(p13)
				
				return if CallbackResult == nil then nil else `(optional) {CallbackResult}`
			end
		end
	},
	{
		name = "videoId",
		check = function(p13)
			-- upvalues: v26 (copy)
			if p13 == nil then
				return nil
			else
				local CallbackResult = v26(p13)
				
				return if CallbackResult == nil then nil else `(optional) {CallbackResult}`
			end
		end
	},
	{
		name = "videoHash",
		check = function(p13)
			-- upvalues: v2 (copy)
			if p13 == nil then
				return nil
			else
				local CallbackResult = v2(p13)
				
				return if CallbackResult == nil then nil else `(optional) {CallbackResult}`
			end
		end
	},
	{
		name = "videoTitle",
		check = function(p13)
			-- upvalues: v2 (copy)
			if p13 == nil then
				return nil
			else
				local CallbackResult = v2(p13)
				
				return if CallbackResult == nil then nil else `(optional) {CallbackResult}`
			end
		end
	}
}

local function v28(p13): string?
	-- upvalues: list9 (copy)
	if type(p13) ~= "table" then
		return `table expected, got {typeof(p13)}`
	end
	local CheckResult = nil
	for _, value in list9 do
		CheckResult = value.check(p13[value.name])
		
		if CheckResult ~= nil then
			return `[interface] bad value for {value.name}:\n\t{CheckResult}`
		end
	end
	return nil
end

local list10 = {
	{
		name = "data",
		check = function(List): string?
			-- upvalues: v28 (copy)
			if type(List) ~= "table" then
				return `[array] table expected, got {typeof(List)}`
			end
			local Count = 0
			while List[Count + 1] ~= nil do
				Count += 1
			end
			for i in List do
				if type(i) ~= "number" then
					return `[array] bad key {tostring(i)}:\n\tnumber expected, got {typeof(i)}`
				end
				if i % 1 ~= 0 then
					return `[array] bad key {tostring(i)}:\n\tinteger expected, got {i}`
				elseif i < 1 or Count < i then
					return `[array] key {tostring(i)} must be sequential`
				end
			end
			local CallbackResult = nil
			for i1, value in List do
				CallbackResult = v28(value)
				
				if CallbackResult ~= nil then
					return `[array] bad value for key {tostring(i1)}:\n\t{CallbackResult}`
				end
			end
			return nil
		end
	}
}

local function v30(p14): string?
	-- upvalues: list10 (copy)
	if type(p14) ~= "table" then
		return `table expected, got {typeof(p14)}`
	end
	local CheckResult = nil
	for _, value in list10 do
		CheckResult = value.check(p14[value.name])
		
		if CheckResult ~= nil then
			return `[interface] bad value for {value.name}:\n\t{CheckResult}`
		end
	end
	return nil
end

local list11 = {
	{ name = "universeId", check = Check },
	{ name = "isPlayable", check = Check1 },
	{
		name = "playabilityStatus",
		check = function(p15)
			-- upvalues: v2 (copy)
			if p15 == nil then
				return nil
			else
				local CallbackResult = v2(p15)
				
				return if CallbackResult == nil then nil else `(optional) {CallbackResult}`
			end
		end
	}
}

local function v32(p15): string?
	-- upvalues: list11 (copy)
	if type(p15) ~= "table" then
		return `table expected, got {typeof(p15)}`
	end
	local CheckResult = nil
	for _, value in list11 do
		CheckResult = value.check(p15[value.name])
		
		if CheckResult ~= nil then
			return `[interface] bad value for {value.name}:\n\t{CheckResult}`
		end
	end
	return nil
end

local function v33(List): string?
	-- upvalues: v32 (copy)
	if type(List) ~= "table" then
		return `[array] table expected, got {typeof(List)}`
	end
	local Count = 0
	while List[Count + 1] ~= nil do
		Count += 1
	end
	for i in List do
		if type(i) ~= "number" then
			return `[array] bad key {tostring(i)}:\n\tnumber expected, got {typeof(i)}`
		end
		if i % 1 ~= 0 then
			return `[array] bad key {tostring(i)}:\n\tinteger expected, got {i}`
		elseif i < 1 or Count < i then
			return `[array] key {tostring(i)} must be sequential`
		end
	end
	local CallbackResult = nil
	for i1, value in List do
		CallbackResult = v32(value)
		
		if CallbackResult ~= nil then
			return `[array] bad value for key {tostring(i1)}:\n\t{CallbackResult}`
		end
	end
	return nil
end

local list12 = {
	{
		name = "userVote",
		check = function(p16)
			-- upvalues: Check1 (copy)
			if p16 == nil then
				return nil
			else
				local CallbackResult = Check1(p16)
				
				return if CallbackResult == nil then nil else `(optional) {CallbackResult}`
			end
		end
	},
	{ name = "canVote", check = Check1 },
	{
		name = "reasonForNotVoteable",
		check = function(p16)
			-- upvalues: v2 (copy)
			if p16 == nil then
				return nil
			else
				local CallbackResult = v2(p16)
				
				return if CallbackResult == nil then nil else `(optional) {CallbackResult}`
			end
		end
	}
}

local function v35(p16): string?
	-- upvalues: list12 (copy)
	if type(p16) ~= "table" then
		return `table expected, got {typeof(p16)}`
	end
	local CheckResult = nil
	for _, value in list12 do
		CheckResult = value.check(p16[value.name])
		
		if CheckResult ~= nil then
			return `[interface] bad value for {value.name}:\n\t{CheckResult}`
		end
	end
	return nil
end

local config = {
	GetAgeRecommendation = {
		analyticsKey = "requestAgeRecommendation",
		base = "apis",
		from = "modules/app-common/data-hydration/src/Game/AgeRecommendations/fetchAgeRecommendation.lua:12-29",
		method = "POST",
		name = "GetAgeRecommendation",
		path = "/experience-guidelines-api/experience-guidelines/get-age-recommendation",
		body = { universeId = { field = "universeId", kind = "field" } },
		retry = { maxRetryCount = 4 }
	},
	GetDeveloperProductStatuses = {
		analyticsKey = "fetchGameDeveloperProductStatuses",
		base = "apis",
		from = "modules/app-common/data-hydration/src/Game/GameDeveloperProduct/GameDeveloperProductUrlBuilder.lua:9-13",
		method = "GET",
		name = "GetDeveloperProductStatuses",
		path = "/game-transactions/v1/receipts",
		query = {
			locationType = { kind = "literal", value = "ExperienceDetailPage" },
			placeId = { field = "placeId", kind = "field" },
			playerId = { field = "playerId", kind = "field" },
			status = { kind = "literal", value = "pending" }
		}
	},
	GetGameDetails = {
		analyticsKey = "requestGameDetails",
		base = "games",
		from = "modules/app-common/data-hydration/src/Game/GameInfo/fetchGameDetails.lua:11-23",
		method = "GET",
		name = "GetGameDetails",
		path = "/v1/games",
		query = { universeIds = { field = "universeIds", kind = "field" } }
	},
	GetGameIcons = {
		analyticsKey = "games-icons.get",
		base = "thumbnails",
		from = "modules/app-common/data-hydration/src/Game/GameIcon/fetchGameIcons.lua:45-60",
		method = "GET",
		name = "GetGameIcons",
		path = "/v1/games/icons",
		query = {
			format = { kind = "literal", value = "png" },
			size = { field = "size", kind = "field" },
			universeIds = { field = "universeIds", kind = "field" }
		}
	},
	GetGameIconsFromEdge = {
		analyticsKey = "games-icons.get",
		base = "thumbnailsDelivery",
		from = "modules/app-common/data-hydration/src/Game/GameIcon/fetchGameIcons.lua:45-60",
		method = "GET",
		name = "GetGameIconsFromEdge",
		path = "/v1/games/icons",
		query = {
			format = { kind = "literal", value = "png" },
			size = { field = "size", kind = "field" },
			universeIds = { field = "universeIds", kind = "field" }
		}
	},
	GetGameMedia = {
		analyticsKey = "fetchGameMedia",
		base = "games",
		from = "modules/app-common/data-hydration/src/Game/GameMedia/fetchGameMedia.lua:11-26",
		method = "GET",
		name = "GetGameMedia",
		path = "/v2/games/{universeId}/media"
	},
	GetGameVotes = {
		analyticsKey = "requestVotes",
		base = "games",
		from = "modules/app-common/data-hydration/src/Game/Votes/fetchVotes.lua:11-22",
		method = "GET",
		name = "GetGameVotes",
		path = "/v1/games/votes",
		query = { universeIds = { field = "universeIds", kind = "field" } }
	},
	GetGamesProductInfo = {
		base = "games",
		from = "modules/discovery/game-product-info-rodux/src/GamesGetProductInfo.lua:34-37",
		method = "GET",
		name = "GetGamesProductInfo",
		path = "/v1/games/games-product-info",
		retry = false,
		shouldSendAnalytics = false,
		query = { universeIds = { field = "universeIds", kind = "field" } }
	},
	GetPlayabilityStatus = {
		analyticsKey = "requestPlayability",
		base = "games",
		from = "modules/app-common/data-hydration/src/Game/Playability/fetchPlayability.lua:11-22",
		method = "GET",
		name = "GetPlayabilityStatus",
		path = "/v1/games/multiget-playability-status",
		query = { universeIds = { field = "universeIds", kind = "field" } }
	},
	GetShowAgeVerificationOverlay = {
		base = "voice",
		from = "modules/communication/voice-chat/src/AgeVerificationOverlay/GetShowAgeVerificationOverlay.lua:11-21",
		method = "GET",
		name = "GetShowAgeVerificationOverlay",
		path = "/v1/settings/verify/show-age-verification-overlay/{universeId}",
		retry = false,
		shouldSendAnalytics = false
	},
	GetSortsMetadata = {
		analyticsKey = "exploreGetSortsMetadata",
		base = "apis",
		from = "modules/discovery/discovery-monolith/src/Modules/LuaApp/Http/Requests/ExploreApi/ExploreGetSortsMetadata.lua:21-34",
		method = "GET",
		name = "GetSortsMetadata",
		path = "/charts-api/v1/get-sorts-metadata",
		query = { sessionId = { field = "sessionId", kind = "field" } }
	},
	GetUniverseGamePasses = {
		analyticsKey = "fetchGamePasses",
		base = "apis",
		from = "modules/app-common/data-hydration/src/Game/GamePass/GamePassUrlBuilder.lua:9-18",
		method = "GET",
		name = "GetUniverseGamePasses",
		path = "/game-passes/v1/universes/{universeId}/game-passes",
		query = {
			pageSize = { kind = "literal", value = 50 },
			passView = { kind = "literal", value = "Full" }
		}
	},
	GetUserVote = {
		analyticsKey = "requestUserVote",
		base = "games",
		from = "modules/app-common/data-hydration/src/Game/Votes/fetchUserVote.lua:11-26",
		method = "GET",
		name = "GetUserVote",
		path = "/v1/games/{universeId}/votes/user"
	},
	UpdateUserVote = {
		analyticsKey = "requestUserVoteUpdate",
		base = "games",
		from = "modules/app-common/data-hydration/src/Game/Votes/requestUserVoteUpdate.lua:13-34",
		method = "PATCH",
		name = "UpdateUserVote",
		path = "/v1/games/{universeId}/user-votes",
		body = { vote = { field = "vote", kind = "field" } },
		retry = { maxRetryCount = 4 }
	}
}
local GamesRequestsModule = { definitions = table.freeze(config) }

local function decodeGetAgeRecommendation(p17)
	-- upvalues: GamesRequestsModule (copy)
	local CheckGetAgeRecommendationResult, CheckGetAgeRecommendationResult2 = GamesRequestsModule.checkGetAgeRecommendation(p17)
	
	if not CheckGetAgeRecommendationResult then
		error(`GetAgeRecommendation response: {CheckGetAgeRecommendationResult2}`)
	end
	return p17
end

local function decodeGetDeveloperProductStatuses(p17)
	return p17
end

local function decodeGetGameDetails(p17)
	-- upvalues: GamesRequestsModule (copy)
	local CheckGetGameDetailsResult, CheckGetGameDetailsResult2 = GamesRequestsModule.checkGetGameDetails(p17)
	
	if not CheckGetGameDetailsResult then
		error(`GetGameDetails response: {CheckGetGameDetailsResult2}`)
	end
	return p17
end

local function decodeGetGameIcons(p17)
	return p17
end

local function decodeGetGameIconsFromEdge(p17)
	return p17
end

local function decodeGetGameMedia(p17)
	-- upvalues: GamesRequestsModule (copy)
	local CheckGetGameMediaResult, CheckGetGameMediaResult2 = GamesRequestsModule.checkGetGameMedia(p17)
	
	if not CheckGetGameMediaResult then
		error(`GetGameMedia response: {CheckGetGameMediaResult2}`)
	end
	return p17
end

local function decodeGetGameVotes(p17)
	return p17
end

local function decodeGetGamesProductInfo(p17)
	return p17
end

local function decodeGetPlayabilityStatus(p17)
	-- upvalues: GamesRequestsModule (copy)
	local CheckGetPlayabilityStatusResult, CheckGetPlayabilityStatusResult2 = GamesRequestsModule.checkGetPlayabilityStatus(p17)
	
	if not CheckGetPlayabilityStatusResult then
		error(`GetPlayabilityStatus response: {CheckGetPlayabilityStatusResult2}`)
	end
	return p17
end

local function decodeGetShowAgeVerificationOverlay(p17)
	return p17
end

local function decodeGetSortsMetadata(p17)
	return p17
end

local function decodeGetUniverseGamePasses(p17)
	return p17
end

local function decodeGetUserVote(p17)
	-- upvalues: GamesRequestsModule (copy)
	local CheckGetUserVoteResult, CheckGetUserVoteResult2 = GamesRequestsModule.checkGetUserVote(p17)
	
	if not CheckGetUserVoteResult then
		error(`GetUserVote response: {CheckGetUserVoteResult2}`)
	end
	return p17
end

local function decodeUpdateUserVote(p17)
	return p17
end

function GamesRequestsModule.GetAgeRecommendation(p17, p18)
	-- upvalues: SendRequestFunction (copy), config (copy), decodeGetAgeRecommendation (copy)
	return SendRequestFunction(config.GetAgeRecommendation, p17, { decode = p18 or decodeGetAgeRecommendation })
end

function GamesRequestsModule.GetDeveloperProductStatuses(p17, p18)
	-- upvalues: SendRequestFunction (copy), config (copy), decodeGetDeveloperProductStatuses (copy)
	return SendRequestFunction(config.GetDeveloperProductStatuses, p17, { decode = p18 or decodeGetDeveloperProductStatuses })
end

function GamesRequestsModule.GetGameDetails(p17, p18)
	-- upvalues: SendRequestFunction (copy), config (copy), decodeGetGameDetails (copy)
	return SendRequestFunction(config.GetGameDetails, p17, { decode = p18 or decodeGetGameDetails })
end

function GamesRequestsModule.GetGameIcons(p17, p18)
	-- upvalues: SendRequestFunction (copy), config (copy), decodeGetGameIcons (copy)
	return SendRequestFunction(config.GetGameIcons, p17, { decode = p18 or decodeGetGameIcons })
end

function GamesRequestsModule.GetGameIconsFromEdge(p17, p18)
	-- upvalues: SendRequestFunction (copy), config (copy), decodeGetGameIconsFromEdge (copy)
	return SendRequestFunction(config.GetGameIconsFromEdge, p17, { decode = p18 or decodeGetGameIconsFromEdge })
end

function GamesRequestsModule.GetGameMedia(p17, p18)
	-- upvalues: SendRequestFunction (copy), config (copy), decodeGetGameMedia (copy)
	return SendRequestFunction(config.GetGameMedia, p17, { decode = p18 or decodeGetGameMedia })
end

function GamesRequestsModule.GetGameVotes(p17, p18)
	-- upvalues: SendRequestFunction (copy), config (copy), decodeGetGameVotes (copy)
	return SendRequestFunction(config.GetGameVotes, p17, { decode = p18 or decodeGetGameVotes })
end

function GamesRequestsModule.GetGamesProductInfo(p17, p18)
	-- upvalues: SendRequestFunction (copy), config (copy), decodeGetGamesProductInfo (copy)
	return SendRequestFunction(config.GetGamesProductInfo, p17, { decode = p18 or decodeGetGamesProductInfo })
end

function GamesRequestsModule.GetPlayabilityStatus(p17, p18)
	-- upvalues: SendRequestFunction (copy), config (copy), decodeGetPlayabilityStatus (copy)
	return SendRequestFunction(config.GetPlayabilityStatus, p17, { decode = p18 or decodeGetPlayabilityStatus })
end

function GamesRequestsModule.GetShowAgeVerificationOverlay(p17, p18)
	-- upvalues: SendRequestFunction (copy), config (copy), decodeGetShowAgeVerificationOverlay (copy)
	return SendRequestFunction(config.GetShowAgeVerificationOverlay, p17, { decode = p18 or decodeGetShowAgeVerificationOverlay })
end

function GamesRequestsModule.GetSortsMetadata(p17, p18)
	-- upvalues: SendRequestFunction (copy), config (copy), decodeGetSortsMetadata (copy)
	return SendRequestFunction(config.GetSortsMetadata, p17, { decode = p18 or decodeGetSortsMetadata })
end

function GamesRequestsModule.GetUniverseGamePasses(p17, p18)
	-- upvalues: SendRequestFunction (copy), config (copy), decodeGetUniverseGamePasses (copy)
	return SendRequestFunction(config.GetUniverseGamePasses, p17, { decode = p18 or decodeGetUniverseGamePasses })
end

function GamesRequestsModule.GetUserVote(p17, p18)
	-- upvalues: SendRequestFunction (copy), config (copy), decodeGetUserVote (copy)
	return SendRequestFunction(config.GetUserVote, p17, { decode = p18 or decodeGetUserVote })
end

function GamesRequestsModule.UpdateUserVote(p17, p18)
	-- upvalues: SendRequestFunction (copy), config (copy), decodeUpdateUserVote (copy)
	return SendRequestFunction(config.UpdateUserVote, p17, { decode = p18 or decodeUpdateUserVote })
end

function GamesRequestsModule.checkGetAgeRecommendation(p17)
	-- upvalues: v16 (copy)
	local v4 = v16(p17)
	
	return v4 == nil, v4
end

function GamesRequestsModule.checkGetGameDetails(p17)
	-- upvalues: v22 (copy)
	local v4 = v22(p17)
	
	return v4 == nil, v4
end

function GamesRequestsModule.checkGetGameMedia(p17)
	-- upvalues: v30 (copy)
	local v4 = v30(p17)
	
	return v4 == nil, v4
end

function GamesRequestsModule.checkGetPlayabilityStatus(p17)
	-- upvalues: v33 (copy)
	local v4 = v33(p17)
	
	return v4 == nil, v4
end

function GamesRequestsModule.checkGetUserVote(p17)
	-- upvalues: v35 (copy)
	local v4 = v35(p17)
	
	return v4 == nil, v4
end

return GamesRequestsModule