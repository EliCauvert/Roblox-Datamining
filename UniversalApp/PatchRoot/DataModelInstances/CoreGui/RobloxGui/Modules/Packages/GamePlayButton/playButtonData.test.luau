local Parent = script:FindFirstAncestor("GamePlayButton").Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local SignalsModule = require(Parent.Signals)
local CountNodesModule = require(Parent.Dev.PageRuntimeDev.countNodes)
local AfterEach = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local v1 = require(Parent.Dev.EngineSignalsDev.createFakeEngineSignals)()
v1.engineFeatures.VoiceChatSupported = true
Jest.mock(Parent.EngineSignals.engineMembers, function()
	-- upvalues: v1 (copy)
	return v1.module
end)
local PlayButtonDataModule = require(script.Parent.playButtonData)
local Callback = FakeRuntimeHostsModule(AfterEach)
DescribeFunction("playButtonData cost", function()
	-- upvalues: ItFunction (copy), Callback (copy), Parent (copy), CountNodesModule (copy), ExpectFunction (copy), PlayButtonDataModule (copy)
	ItFunction("SHOULD make at most the ruled 2 signals per store key, with no computed or effect", function()
		-- upvalues: Callback (upval), Parent (upval), CountNodesModule (upval), ExpectFunction (upval)
		Callback()
		
		for _, value in {
			require(Parent.Games.Generated.DataStores.PlayabilityDataStore).get(),
			require(Parent.Games.Generated.DataStores.GameInfoDataStore).get(),
			require(Parent.Games.Generated.DataStores.AgeVerificationOverlayDataStore).get(),
			require(Parent.Games.Generated.DataStores.AgeRecommendationDataStore).get()
		} do
			local CountNodesModuleResult = CountNodesModule(function()
				-- upvalues: value (copy)
				value.get("1")
			end)
			ExpectFunction(CountNodesModuleResult.signals).toBeLessThanOrEqual(2)
			ExpectFunction(CountNodesModuleResult.computeds).toBeLessThanOrEqual(0)
			ExpectFunction(CountNodesModuleResult.effects).toBeLessThanOrEqual(0)
		end
	end)
	ItFunction("SHOULD depend on the host's policy signal through one edge per state computed", function()
		-- upvalues: Callback (upval), PlayButtonDataModule (upval), ExpectFunction (upval)
		local t = {}
		Callback().experiments.policy("DisablePlayableWhenLoading", function(Key)
			-- upvalues: t (copy)
			t[Key] = true
			
			return function() end
		end)
		local t1 = {}
		PlayButtonDataModule.state(function(Key)
			-- upvalues: t1 (copy)
			t1[Key] = true
			
			return function() end
		end, "1", { isPlayableWhenLoading = true })
		local Count = 0
		
		for i in t do
			if t1[i] then
				Count += 1
			end
		end
		ExpectFunction(next(t) ~= nil).toBe(true)
		ExpectFunction(Count).toBe(1)
	end)
	ItFunction("SHOULD fetch one more universe with at most 6 signals and no effect (regression guard)", function()
		-- upvalues: Callback (upval), PlayButtonDataModule (upval), CountNodesModule (upval), ExpectFunction (upval)
		Callback()
		PlayButtonDataModule.fetch("1")
		local CountNodesModuleResult = CountNodesModule(function()
			-- upvalues: PlayButtonDataModule (upval)
			PlayButtonDataModule.fetch("2")
		end)
		ExpectFunction(CountNodesModuleResult.signals).toBeLessThanOrEqual(6)
		ExpectFunction(CountNodesModuleResult.computeds).toBeLessThanOrEqual(0)
		ExpectFunction(CountNodesModuleResult.effects).toBeLessThanOrEqual(0)
	end)
end)
DescribeFunction("playButtonData fetch", function()
	-- upvalues: ItFunction (copy), Callback (copy), Parent (copy), PlayButtonDataModule (copy), ExpectFunction (copy)
	ItFunction("SHOULD fetch a hydrated game's info and not refetch a fetched one", function()
		-- upvalues: Callback (upval), Parent (upval), PlayButtonDataModule (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		CallbackResult.set.userId(1)
		local List = {}
		CallbackResult.respond(function(p1)
			-- upvalues: List (copy)
			if string.find(p1.url, "games.roblox.com/v1/games?", 1, true) then
				table.insert(List, p1.url)
			end
			return { ok = false, status = 404, body = "", headers = {} }
		end)
		local GetResult = require(Parent.Games.Generated.DataStores.GameInfoDataStore).get()
		GetResult.updateMany({ ["1"] = { rootPlaceId = "10", name = "Hydrated" } }, false)
		GetResult.updateMany({ ["2"] = { rootPlaceId = "20", maxPlayers = 10 } })
		PlayButtonDataModule.fetch("1")
		PlayButtonDataModule.fetch("2")
		CallbackResult.advance(1)
		ExpectFunction(List).toEqual({ "https://games.roblox.com/v1/games?universeIds=1" })
	end)
end)
DescribeFunction("playButtonData fetch product info", function()
	-- upvalues: ItFunction (copy), Callback (copy), Parent (copy), PlayButtonDataModule (copy), ExpectFunction (copy)
	ItFunction("SHOULD fetch the product info of a game that must be bought, and no other", function()
		-- upvalues: Callback (upval), Parent (upval), PlayButtonDataModule (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		CallbackResult.set.userId(1)
		local List = {}
		CallbackResult.respond(function(p1)
			-- upvalues: List (copy)
			if string.find(p1.url, "games-product-info", 1, true) then
				table.insert(List, p1.url)
			end
			return { ok = false, status = 404, body = "", headers = {} }
		end)
		local GetResult = require(Parent.Games.Generated.DataStores.PlayabilityDataStore).get()
		GetResult.update("1", {
			isPlayable = false,
			playabilityStatus = "PurchaseRequired"
		})
		GetResult.update("2", { isPlayable = true, playabilityStatus = "Playable" })
		PlayButtonDataModule.fetch("1")
		PlayButtonDataModule.fetch("2")
		CallbackResult.advance(1)
		ExpectFunction(#List).toBe(1)
		ExpectFunction(string.find(List[1], "universeIds=1", 1, true) ~= nil).toBe(true)
	end)
end)
DescribeFunction("playButtonData cached playability", function()
	-- upvalues: ItFunction (copy), Callback (copy), Parent (copy), ExpectFunction (copy), PlayButtonDataModule (copy)
	ItFunction("SHOULD read the cached playability record after a failed refetch", function()
		-- upvalues: Callback (upval), Parent (upval), ExpectFunction (upval), PlayButtonDataModule (upval)
		local CallbackResult = Callback()
		CallbackResult.set.userId(1)
		CallbackResult.respond(function()
			return { ok = false, status = 500, body = "", headers = {} }
		end)
		local GetResult = require(Parent.Games.Generated.DataStores.PlayabilityDataStore).get()
		GetResult.update("1", {
			isPlayable = false,
			playabilityStatus = "PlusSubscriptionRequired"
		})
		GetResult.refetch("1"):catch(function() end)
		CallbackResult.advance(120)
		ExpectFunction(GetResult.get("1").status(false)).toBe("Failed")
		ExpectFunction(PlayButtonDataModule.playabilityStatus(false, "1")).toBe("PlusSubscriptionRequired")
		ExpectFunction(PlayButtonDataModule.plusRequired(false, "1")).toBe(true)
		ExpectFunction(PlayButtonDataModule.playability(false, "1")).never.toBe(nil)
	end)
end)
DescribeFunction("playButtonData state", function()
	-- upvalues: ItFunction (copy), Callback (copy), Parent (copy), ExpectFunction (copy), PlayButtonDataModule (copy), SignalsModule (copy)
	ItFunction("SHOULD keep loading on parental controls while a hydrated age recommendation lacks the maturity", function()
		-- upvalues: Callback (upval), Parent (upval), ExpectFunction (upval), PlayButtonDataModule (upval)
		local CallbackResult = Callback()
		CallbackResult.set.userId(1)
		CallbackResult.respond(function()
			return { ok = false, status = 404, body = "", headers = {} }
		end)
		require(Parent.Games.Generated.DataStores.PlayabilityDataStore).get().update("1", {
			isPlayable = false,
			playabilityStatus = "ContextualPlayabilityAgeRecommendationParentalControls"
		})
		require(Parent.Games.Generated.DataStores.GameInfoDataStore).get().update("1", { rootPlaceId = "10", maxPlayers = 10 })
		require(Parent.Games.Generated.DataStores.AgeVerificationOverlayDataStore).get().update("1", {})
		local GetResult = require(Parent.Games.Generated.DataStores.AgeRecommendationDataStore).get()
		GetResult.updateMany({ ["1"] = { displayName = "Minimal" } }, false)
		ExpectFunction(PlayButtonDataModule.state(false, "1", { isPlayableWhenLoading = false })).toBe("Loading")
		GetResult.update("1", { displayName = "Minimal", contentMaturity = "minimal" })
		ExpectFunction(PlayButtonDataModule.state(false, "1", { isPlayableWhenLoading = false })).never.toBe("Loading")
	end)
	
	for _, value in {
		{
			"a maturity",
			200,
			"{\"ageRecommendationDetails\":{\"summary\":{\"ageRecommendation\":{\"contentMaturity\":\"mild\"}}}}"
		},
		{
			"an empty response",
			200,
			"{\"ageRecommendationDetails\":{\"summary\":{}}}"
		},
		{ "a failed fetch", 404, "" }
	} do
		local Status = value[2]
		local Body = value[3]
		ItFunction(`SHOULD stop loading once the age recommendation fetch settles with {value[1]}, and after it expires`, function()
			-- upvalues: Callback (upval), Status (copy), Body (copy), Parent (upval), ExpectFunction (upval), PlayButtonDataModule (upval)
			local CallbackResult = Callback()
			CallbackResult.set.userId(1)
			CallbackResult.respond(function(p1)
				-- upvalues: Status (upval), Body (upval)
				return if string.find(p1.url, "get-age-recommendation", 1, true) then {
					ok = Status < 400,
					status = Status,
					body = Body,
					headers = {}
				} else { ok = false, status = 404, body = "", headers = {} }
			end)
			require(Parent.Games.Generated.DataStores.PlayabilityDataStore).get().update("1", {
				isPlayable = false,
				playabilityStatus = "ContextualPlayabilityAgeRecommendationParentalControls"
			})
			require(Parent.Games.Generated.DataStores.GameInfoDataStore).get().update("1", { rootPlaceId = "10", maxPlayers = 10 })
			require(Parent.Games.Generated.DataStores.AgeVerificationOverlayDataStore).get().update("1", {})
			local GetResult = require(Parent.Games.Generated.DataStores.AgeRecommendationDataStore).get()
			GetResult.updateMany({ ["1"] = { displayName = "Minimal" } }, false)
			ExpectFunction(PlayButtonDataModule.state(false, "1", { isPlayableWhenLoading = false })).toBe("Loading")
			GetResult.getAndFetch("1")
			CallbackResult.advance(2)
			ExpectFunction(PlayButtonDataModule.state(false, "1", { isPlayableWhenLoading = false })).never.toBe("Loading")
			CallbackResult.advance(100000)
			ExpectFunction(PlayButtonDataModule.state(false, "1", { isPlayableWhenLoading = false })).never.toBe("Loading")
		end)
	end
	ItFunction("SHOULD stop waiting after a fetch that leaves the maturity empty, through a failed refetch and a fill", function()
		-- upvalues: Callback (upval), Parent (upval), ExpectFunction (upval), PlayButtonDataModule (upval)
		local CallbackResult = Callback()
		CallbackResult.set.userId(1)
		local Flag = false
		CallbackResult.respond(function(p1)
			-- upvalues: Flag (ref)
			return if string.find(p1.url, "get-age-recommendation", 1, true) and not Flag then {
				ok = true,
				status = 200,
				body = "{\"ageRecommendationDetails\":{\"summary\":{\"ageRecommendation\":{\"displayName\":\"Ages 9+\"}}}}",
				headers = {}
			} else { ok = false, status = 404, body = "", headers = {} }
		end)
		require(Parent.Games.Generated.DataStores.PlayabilityDataStore).get().update("1", {
			isPlayable = false,
			playabilityStatus = "ContextualPlayabilityAgeRecommendationParentalControls"
		})
		require(Parent.Games.Generated.DataStores.GameInfoDataStore).get().update("1", { rootPlaceId = "10", maxPlayers = 10 })
		require(Parent.Games.Generated.DataStores.AgeVerificationOverlayDataStore).get().update("1", {})
		local GetResult = require(Parent.Games.Generated.DataStores.AgeRecommendationDataStore).get()
		GetResult.updateMany({ ["1"] = { displayName = "Minimal" } }, false)
		local _1AndFetch = GetResult.getAndFetch("1")
		CallbackResult.advance(2)
		local DataResult = _1AndFetch.data(false)
		ExpectFunction({
			fetched = GetResult.isFetched("1"),
			status = _1AndFetch.status(false),
			maturity = if DataResult then DataResult.contentMaturity else nil
		}).toEqual({ fetched = true, status = "Ready" })
		ExpectFunction(PlayButtonDataModule.state(false, "1", { isPlayableWhenLoading = false })).never.toBe("Loading")
		Flag = true
		GetResult.refetch("1"):catch(function() end)
		CallbackResult.advance(2)
		GetResult.fillMany({ ["1"] = { displayName = "Stored" } })
		ExpectFunction(PlayButtonDataModule.state(false, "1", { isPlayableWhenLoading = false })).never.toBe("Loading")
	end)
	ItFunction("policy default: DisablePlayableWhenLoading (unset lets a loading button read Playable)", function()
		-- upvalues: Callback (upval), ExpectFunction (upval), PlayButtonDataModule (upval)
		Callback()
		ExpectFunction(PlayButtonDataModule.state(false, "1", { isPlayableWhenLoading = true })).toBe("Playable")
		Callback({ policies = { DisablePlayableWhenLoading = true } })
		ExpectFunction(PlayButtonDataModule.state(false, "1", { isPlayableWhenLoading = true })).toBe("Loading")
	end)
	ItFunction("SHOULD recompute the state when DisablePlayableWhenLoading flips, and not for an unchanged value", function()
		-- upvalues: Callback (upval), SignalsModule (upval), PlayButtonDataModule (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		local Count = 0
		local Computed = SignalsModule.createComputed(function(p1)
			-- upvalues: PlayButtonDataModule (upval)
			return PlayButtonDataModule.state(p1, "1", { isPlayableWhenLoading = true })
		end)
		local Effect: () -> () = SignalsModule.createEffect(function(p1)
			-- upvalues: Count (ref), Computed (copy)
			Count += 1
			Computed(p1)
		end)
		ExpectFunction(Computed(false)).toBe("Playable")
		CallbackResult.set.policies({ DisablePlayableWhenLoading = true })
		ExpectFunction(Computed(false)).toBe("Loading")
		local Count1: number = Count
		CallbackResult.set.policies({ DisablePlayableWhenLoading = true, Other = 1 })
		ExpectFunction(Count).toBe(Count1)
		Effect()
	end)
end)