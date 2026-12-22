local HttpService = game:GetService("HttpService")

local function syntheticUniverseIds()
	local List = {}
	
	for i = 3001, 3024 do
		table.insert(List, i)
	end
	for _, value in { 1010, 1020, 4010 } do
		for i1 = value, value + 3 do
			table.insert(List, i1)
		end
	end
	return List
end

local list = {
	"https://tr.rbxcdn.com/180DAY-8c9483d381a2da30608e6b1bce490bef/150/150/Image/Png/noFilter",
	"https://tr.rbxcdn.com/180DAY-05b99e2d282e07f51fa6ecec53647739/150/150/Image/Png/noFilter",
	"https://tr.rbxcdn.com/180DAY-b2b818bde92844d8127edf6e6b791ab4/150/150/Image/Png/noFilter",
	"https://tr.rbxcdn.com/180DAY-ab1484ff8063476d413da09dd25df93f/150/150/Image/Png/noFilter",
	"https://tr.rbxcdn.com/180DAY-26de3a6f3be928df6691f27dc32575c9/150/150/GameIcon2/Png/noFilter",
	"https://tr.rbxcdn.com/180DAY-26de3a6f3be928df6691f27dc32575c9/150/150/GameIcon6/Png/noFilter"
}

local function perUniverse(Input, Key)
	-- upvalues: HttpService (copy), syntheticUniverseIds (copy)
	local Data = HttpService:JSONDecode(Input)
	local List = {}
	
	for _, value in syntheticUniverseIds() do
		local Copy = table.clone(Data)
		Copy[Key] = value
		table.insert(List, Copy)
	end
	return List
end

local function _()
	-- upvalues: HttpService (copy), perUniverse (copy)
	return HttpService:JSONEncode({
		data = perUniverse("{\"id\":3317771874,\"rootPlaceId\":8737899170,\"name\":\"\\ud83e\\udd83 [TURKEY] Pet Simulator 99! \\ud83c\\udf41\",\"description\":\"Create an army of the coolest pets! They will help you get RICH!\\n\\n\\u2728 Currently 3,000+ pets to collect! \\ud83d\\udc3e\\n\\n\\ud83e\\udde1 Thanks for playing!\",\"sourceName\":null,\"sourceDescription\":null,\"creator\":{\"id\":3959677,\"name\":\"BIG Games Pets\",\"type\":\"Group\",\"isRNVAccount\":false,\"hasVerifiedBadge\":true},\"price\":null,\"allowedGearGenres\":[\"All\"],\"allowedGearCategories\":[],\"isGenreEnforced\":false,\"copyingAllowed\":false,\"playing\":55130,\"visits\":2717936148,\"maxPlayers\":10,\"created\":\"2022-02-05T13:30:02.357Z\",\"updated\":\"2026-11-21T19:44:25.568Z\",\"studioAccessToApisAllowed\":false,\"createVipServersAllowed\":false,\"universeAvatarType\":\"MorphToR15\",\"genre\":\"All\",\"genre_l1\":\"Simulation\",\"genre_l2\":\"Incremental Simulator\",\"untranslated_genre_l1\":\"simulation\",\"isAllGenre\":true,\"isFavoritedByUser\":false,\"favoritedCount\":2225802,\"canonicalUrlPath\":\"/games/8737899170/Pet-Simulator-99\",\"isContentRestricted\":false,\"isOfficiallyLicensed\":false,\"isCommunityLicensed\":false}", "id")
	})
end

local _ = function()
	-- upvalues: HttpService (copy), perUniverse (copy)
	return HttpService:JSONEncode((perUniverse("{\"playabilityStatus\":\"GuestProhibited\",\"isPlayable\":false,\"universeId\":3317771874,\"unplayableDisplayText\":null,\"playableUxTreatment\":null,\"upsellUxTreatment\":null,\"privatePlaytestInfo\":null}", "universeId")))
end

return table.freeze({
	["/hello-page/v1/greeting"] = {
		status = 200,
		body = "{\"message\":\"Hello from a recorded fixture\"}"
	},
	["/group-up/v1/active-status"] = {
		status = 200,
		body = "{\"groupUp\":{\"groupUpId\":\"11111111-2222-3333-4444-555555555555\",\"initiatorId\":1,\"createdAtTime\":\"2024-01-01T00:00:00.000+00:00\",\"updatedAtTime\":\"2024-01-01T00:00:10.000+00:00\",\"parentChannelId\":\"fixture-parent-channel\",\"members\":[{\"userId\":1},{\"userId\":2},{\"userId\":3}],\"invitees\":[]}}"
	},
	["/v1/games/icons"] = {
		status = 200,
		body = (function()
			-- upvalues: syntheticUniverseIds (copy), list (copy), HttpService (copy)
			local Data = {}
			
			for i, TargetId in syntheticUniverseIds() do
				table.insert(Data, {
					state = "Completed",
					version = "TN3",
					targetId = TargetId,
					imageUrl = list[(i - 1) % #list + 1]
				})
			end
			return HttpService:JSONEncode({ data = Data })
		end)()
	},
	["/v1/games"] = {
		status = 200,
		body = HttpService:JSONEncode({
			data = perUniverse("{\"id\":3317771874,\"rootPlaceId\":8737899170,\"name\":\"\\ud83e\\udd83 [TURKEY] Pet Simulator 99! \\ud83c\\udf41\",\"description\":\"Create an army of the coolest pets! They will help you get RICH!\\n\\n\\u2728 Currently 3,000+ pets to collect! \\ud83d\\udc3e\\n\\n\\ud83e\\udde1 Thanks for playing!\",\"sourceName\":null,\"sourceDescription\":null,\"creator\":{\"id\":3959677,\"name\":\"BIG Games Pets\",\"type\":\"Group\",\"isRNVAccount\":false,\"hasVerifiedBadge\":true},\"price\":null,\"allowedGearGenres\":[\"All\"],\"allowedGearCategories\":[],\"isGenreEnforced\":false,\"copyingAllowed\":false,\"playing\":55130,\"visits\":2717936148,\"maxPlayers\":10,\"created\":\"2022-02-05T13:30:02.357Z\",\"updated\":\"2026-11-21T19:44:25.568Z\",\"studioAccessToApisAllowed\":false,\"createVipServersAllowed\":false,\"universeAvatarType\":\"MorphToR15\",\"genre\":\"All\",\"genre_l1\":\"Simulation\",\"genre_l2\":\"Incremental Simulator\",\"untranslated_genre_l1\":\"simulation\",\"isAllGenre\":true,\"isFavoritedByUser\":false,\"favoritedCount\":2225802,\"canonicalUrlPath\":\"/games/8737899170/Pet-Simulator-99\",\"isContentRestricted\":false,\"isOfficiallyLicensed\":false,\"isCommunityLicensed\":false}", "id")
		})
	},
	["/v1/games/multiget-playability-status"] = {
		status = 200,
		body = HttpService:JSONEncode((perUniverse("{\"playabilityStatus\":\"GuestProhibited\",\"isPlayable\":false,\"universeId\":3317771874,\"unplayableDisplayText\":null,\"playableUxTreatment\":null,\"upsellUxTreatment\":null,\"privatePlaytestInfo\":null}", "universeId")))
	},
	["/platform-chat-api/v1/metadata"] = { status = 200, body = "{\"isChatEnabled\":true}" },
	["/v1/users/1/friends/online"] = { status = 200, body = "{\"data\":[]}" },
	["/user-profile-api/v1/user/profiles/get-profiles"] = {
		status = 200,
		body = "{\"profileDetails\":[{\"userId\":1,\"names\":{\"combinedName\":\"Dev User\",\"username\":\"devuser\"},\"isVerified\":false,\"hasRobloxSubscription\":false}]}"
	},
	["/v2/stream-notifications/unread-count"] = {
		status = 200,
		body = "{\"unreadNotifications\":0,\"statusMessage\":\"\"}"
	},
	["/robuxbadge/v1/robuxbadge"] = {
		status = 200,
		body = "{\"is_virtual_item_available\":false,\"active_virtual_item_start_time_seconds_utc\":0}"
	}
})