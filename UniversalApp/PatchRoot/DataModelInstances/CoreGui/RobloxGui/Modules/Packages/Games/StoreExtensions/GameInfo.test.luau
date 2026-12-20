local Games = script:FindFirstAncestor("Games")
local Parent = Games.Parent
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CreatorDataStoreModule = require(Parent.Creators.Generated.DataStores.CreatorDataStore)
local GameInfoDataStoreModule = require(Games.Generated.DataStores.GameInfoDataStore)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)
DescribeFunction("GameInfo store", function()
	-- upvalues: ItFunction (copy), Callback (copy), GameInfoDataStoreModule (copy), ExpectFunction (copy), CreatorDataStoreModule (copy), DefaultHostFlagsModule (copy)
	ItFunction("maps the fetched record, trims the name and indexes the root place", function()
		-- upvalues: Callback (upval), GameInfoDataStoreModule (upval), ExpectFunction (upval), CreatorDataStoreModule (upval), DefaultHostFlagsModule (upval)
		local CallbackResult = Callback()
		CallbackResult.set.userId(1)
		local List = {}
		CallbackResult.respond(function(p1)
			-- upvalues: List (copy)
			table.insert(List, p1.url)
			
			return {
				ok = true,
				status = 200,
				body = "{\"data\":[{\"id\":1,\"rootPlaceId\":11,\"name\":\"  Obby  \",\"description\":\"d\",\"creator\":{\"id\":7,\"name\":\"Builder\",\"type\":\"User\",\"hasVerifiedBadge\":true},\"playing\":3,\"visits\":40,\"maxPlayers\":20,\"created\":\"2020-01-01T00:00:00Z\",\"updated\":\"2026-01-01T00:00:00Z\",\"favoritedCount\":8,\"genre_l1\":\"Obby\",\"genre_l2\":\"Tower\",\"canonicalUrlPath\":\"/games/1/Obby\",\"isOfficiallyLicensed\":false,\"isCommunityLicensed\":true}]}",
				headers = {}
			}
		end)
		local GetResult = GameInfoDataStoreModule.get()
		local _1AndFetch = GetResult.getAndFetch("1")
		local _2AndFetch = GetResult.getAndFetch("2")
		CallbackResult.advance(1)
		ExpectFunction(List).toEqual({ "https://games.roblox.com/v1/games?universeIds=1%2C2" })
		ExpectFunction(_1AndFetch.data(false)).toEqual({
			id = 1,
			name = "Obby",
			description = "d",
			rootPlaceId = "11",
			creatorType = "User",
			creatorId = 7,
			playerCount = 3,
			totalVisits = 40,
			maxPlayers = 20,
			createdDate = "2020-01-01T00:00:00Z",
			updatedDate = "2026-01-01T00:00:00Z",
			favoriteCount = 8,
			genreL1 = "Obby",
			genreL2 = "Tower",
			canonicalUrlPath = "/games/1/Obby",
			isOfficiallyLicensed = false,
			isCommunityLicensed = true,
			isUnavailable = false
		})
		ExpectFunction(GetResult.getUniverseIdForPlaceId(11)).toBe("1")
		ExpectFunction(CreatorDataStoreModule.get().get("7").data(false)).toEqual({
			creatorId = "7",
			creatorName = "Builder",
			creatorType = "User",
			isVerified = true,
			creator_id = "7",
			creator_name = "Builder",
			creator_type = "User",
			is_verified = true
		})
		
		if DefaultHostFlagsModule().inExperienceDetailsEnabled then
			ExpectFunction(_2AndFetch.data(false)).toEqual({ isUnavailable = true })
			
			return
		else
			ExpectFunction(_2AndFetch.data(false)).toBeNil()
		end
	end)
	ItFunction("marks a game the response returns again available", function()
		-- upvalues: DefaultHostFlagsModule (upval), Callback (upval), GameInfoDataStoreModule (upval), ExpectFunction (upval)
		local Copy = table.clone(DefaultHostFlagsModule())
		Copy.inExperienceDetailsEnabled = true
		local CallbackResult = Callback({ flags = Copy })
		CallbackResult.set.userId(1)
		local Body = "{\"data\":[]}"
		CallbackResult.respond(function()
			-- upvalues: Body (ref)
			return { ok = true, status = 200, body = Body, headers = {} }
		end)
		local GetResult = GameInfoDataStoreModule.get()
		local _1AndFetch = GetResult.getAndFetch("1")
		CallbackResult.advance(1)
		ExpectFunction(_1AndFetch.data(false)).toEqual({ isUnavailable = true })
		Body = "{\"data\":[{\"id\":1,\"rootPlaceId\":11,\"name\":\"  Obby  \",\"description\":\"d\",\"creator\":{\"id\":7,\"name\":\"Builder\",\"type\":\"User\",\"hasVerifiedBadge\":true},\"playing\":3,\"visits\":40,\"maxPlayers\":20,\"created\":\"2020-01-01T00:00:00Z\",\"updated\":\"2026-01-01T00:00:00Z\",\"favoritedCount\":8,\"genre_l1\":\"Obby\",\"genre_l2\":\"Tower\",\"canonicalUrlPath\":\"/games/1/Obby\",\"isOfficiallyLicensed\":false,\"isCommunityLicensed\":true}]}"
		GetResult.refetch("1")
		CallbackResult.advance(1)
		local DataResult = _1AndFetch.data(false)
		ExpectFunction(DataResult.name).toBe("Obby")
		ExpectFunction(DataResult.isUnavailable).toBe(false)
	end)
	ItFunction("replaces a hydrated record on a fetch, dropping a field the response omits and keeping one it never fills", function()
		-- upvalues: Callback (upval), GameInfoDataStoreModule (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		CallbackResult.set.userId(1)
		CallbackResult.respond(function()
			return {
				ok = true,
				status = 200,
				body = "{\"data\":[{\"id\":1,\"rootPlaceId\":11,\"name\":\"Obby\",\"playing\":3,\"visits\":40}]}",
				headers = {}
			}
		end)
		local GetResult = GameInfoDataStoreModule.get()
		GetResult.updateMany({
			["1"] = {
				name = "Hydrated",
				genreL2 = "Tower",
				summary = "Hydrated summary"
			}
		}, false)
		local _1AndFetch = GetResult.getAndFetch("1")
		CallbackResult.advance(1)
		local DataResult = _1AndFetch.data(false)
		ExpectFunction(DataResult.name).toBe("Obby")
		ExpectFunction(DataResult.genreL2).toBeNil()
		ExpectFunction(DataResult.summary).toBe("Hydrated summary")
	end)
	ItFunction("keeps a hydrated record's fields when a fetch marks the id unavailable", function()
		-- upvalues: DefaultHostFlagsModule (upval), Callback (upval), GameInfoDataStoreModule (upval), ExpectFunction (upval)
		local Copy = table.clone(DefaultHostFlagsModule())
		Copy.inExperienceDetailsEnabled = true
		local CallbackResult = Callback({ flags = Copy })
		CallbackResult.set.userId(1)
		CallbackResult.respond(function()
			return {
				ok = true,
				status = 200,
				body = "{\"data\":[]}",
				headers = {}
			}
		end)
		local GetResult = GameInfoDataStoreModule.get()
		GetResult.updateMany({ ["1"] = { name = "Hydrated", rootPlaceId = 10 } }, false)
		local _1AndFetch = GetResult.getAndFetch("1")
		CallbackResult.advance(1)
		ExpectFunction(_1AndFetch.data(false)).toEqual({
			name = "Hydrated",
			rootPlaceId = 10,
			isUnavailable = true
		})
	end)
	ItFunction("keeps the record of a response with a wrong-typed field while the flag is off", function()
		-- upvalues: DefaultHostFlagsModule (upval), Callback (upval), GameInfoDataStoreModule (upval), ExpectFunction (upval)
		local Copy = table.clone(DefaultHostFlagsModule())
		Copy.inExperienceDetailsEnabled = false
		local CallbackResult = Callback({ flags = Copy })
		CallbackResult.set.userId(1)
		CallbackResult.respond(function()
			return {
				ok = true,
				status = 200,
				body = "{\"data\":[{\"id\":1,\"rootPlaceId\":11,\"name\":\"Obby\",\"playing\":\"many\"}]}",
				headers = {}
			}
		end)
		local _1AndFetch = GameInfoDataStoreModule.get().getAndFetch("1")
		CallbackResult.advance(1)
		ExpectFunction(_1AndFetch.status(false)).toBe("Ready")
		local DataResult = _1AndFetch.data(false)
		ExpectFunction(if DataResult then DataResult.name else nil).toBe("Obby")
	end)
	ItFunction("writes no creator for a response the store drops", function()
		-- upvalues: Callback (upval), GameInfoDataStoreModule (upval), ExpectFunction (upval), CreatorDataStoreModule (upval)
		local CallbackResult = Callback()
		CallbackResult.set.userId(1)
		CallbackResult.respond(function()
			return {
				ok = true,
				status = 200,
				body = "{\"data\":[{\"id\":1,\"rootPlaceId\":11,\"name\":\"  Obby  \",\"description\":\"d\",\"creator\":{\"id\":7,\"name\":\"Builder\",\"type\":\"User\",\"hasVerifiedBadge\":true},\"playing\":3,\"visits\":40,\"maxPlayers\":20,\"created\":\"2020-01-01T00:00:00Z\",\"updated\":\"2026-01-01T00:00:00Z\",\"favoritedCount\":8,\"genre_l1\":\"Obby\",\"genre_l2\":\"Tower\",\"canonicalUrlPath\":\"/games/1/Obby\",\"isOfficiallyLicensed\":false,\"isCommunityLicensed\":true}]}",
				headers = {}
			}
		end)
		local GetResult = GameInfoDataStoreModule.get()
		local HoldResult: () -> () = CallbackResult.hold()
		GetResult.getAndFetch("1")
		CallbackResult.advance(1)
		GetResult.clear()
		HoldResult()
		CallbackResult.advance(1)
		ExpectFunction(GetResult.get("1").data(false)).toBeNil()
		ExpectFunction(CreatorDataStoreModule.get().get("7").data(false)).toBeNil()
	end)
	ItFunction("indexes the root place on update and updateMany", function()
		-- upvalues: Callback (upval), GameInfoDataStoreModule (upval), ExpectFunction (upval)
		Callback()
		local GetResult = GameInfoDataStoreModule.get()
		GetResult.update("5", { rootPlaceId = "55" })
		GetResult.updateMany({ ["6"] = { rootPlaceId = 66 } })
		ExpectFunction(GetResult.getUniverseIdForPlaceId("55")).toBe("5")
		ExpectFunction(GetResult.getUniverseIdForPlaceId(66)).toBe("6")
		ExpectFunction(GetResult.getUniverseIdForPlaceId("77")).toBeNil()
	end)
	ItFunction("indexes the root place on fillMany", function()
		-- upvalues: Callback (upval), GameInfoDataStoreModule (upval), ExpectFunction (upval)
		Callback()
		local GetResult = GameInfoDataStoreModule.get()
		GetResult.fillMany({ ["8"] = { rootPlaceId = 88 } })
		ExpectFunction(GetResult.getUniverseIdForPlaceId(88)).toBe("8")
	end)
	ItFunction("indexes the root place memory kept on fillMany, not the stored copy's", function()
		-- upvalues: Callback (upval), GameInfoDataStoreModule (upval), ExpectFunction (upval)
		Callback()
		local GetResult = GameInfoDataStoreModule.get()
		GetResult.update("8", { rootPlaceId = "88" })
		GetResult.fillMany({ ["8"] = { rootPlaceId = "99" } })
		ExpectFunction(GetResult.getUniverseIdForPlaceId(88)).toBe("8")
		ExpectFunction(GetResult.getUniverseIdForPlaceId(99)).toBeNil()
	end)
end)