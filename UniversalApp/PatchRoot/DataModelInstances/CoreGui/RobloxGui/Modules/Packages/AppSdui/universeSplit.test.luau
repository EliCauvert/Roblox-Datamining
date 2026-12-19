local AppSdui = script:FindFirstAncestor("AppSdui")
local Parent = AppSdui.Parent
local DataStatus = require(Parent.Data.DataStatus).DataStatus
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local AgeRecommendationDataStoreModule = require(Parent.Games.Generated.DataStores.AgeRecommendationDataStore)
local GameInfoDataStoreModule = require(Parent.Games.Generated.DataStores.GameInfoDataStore)
local SduiDataBinderModule = require(Parent.SduiBuilder.SduiDataBinder)
local SignalsModule = require(Parent.Signals)
local VotesDataStoreModule = require(Parent.Games.Generated.DataStores.VotesDataStore)
local HydrationSourcesModule = require(AppSdui.Generated.HydrationSources)
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)

local function withAliases(Tbl)
	local Copy = table.clone(Tbl)
	
	for i, value in Tbl do
		Copy[string.gsub(i, "_(%l)", string.upper)] = value
	end
	return Copy
end

local function _(p1, p2)
	local GetResult, GetResult2 = p1.get().get(p2)
	
	return GetResult.data(false), GetResult2
end

local function readBinding(p1, p2, p3)
	-- upvalues: SduiDataBinderModule (copy)
	local t = {}
	local UniverseFieldValue, UniverseFieldValue2 = SduiDataBinderModule.getFieldValue("universe", { "universe", p1 }, p2, function(Key)
		-- upvalues: t (copy)
		t[Key] = true
		
		return function() end
	end, p3)
	local Sources = 0
	
	for _ in t do
		Sources += 1
	end
	return {
		value = UniverseFieldValue,
		status = UniverseFieldValue2,
		sources = Sources
	}
end

local _ = function(p4, p5)
	local v1 = 0
	p4.respond(function(p6)
		-- upvalues: v1 (ref), p5 (copy)
		if string.find(p6.url, "games.roblox.com/v1/games?", 1, true) then
			v1 += 1
		end
		return if p5 then { ok = false, status = 500, body = "", headers = {} } else {
			ok = true,
			status = 200,
			body = "{\"data\":[{\"id\":5,\"rootPlaceId\":50,\"name\":\"Fetched\"}]}",
			headers = {}
		}
	end)
	
	return function()
		-- upvalues: v1 (ref)
		return v1
	end
end

DescribeFunction("the universe split write", function()
	-- upvalues: ItFunction (copy), Callback (copy), HydrationSourcesModule (copy), SduiDataBinderModule (copy), withAliases (copy), GameInfoDataStoreModule (copy), ExpectFunction (copy), VotesDataStoreModule (copy), AgeRecommendationDataStoreModule (copy)
	ItFunction("SHOULD put each field in its one home store and mark no store fresh", function()
		-- upvalues: Callback (upval), HydrationSourcesModule (upval), SduiDataBinderModule (upval), withAliases (upval), GameInfoDataStoreModule (upval), ExpectFunction (upval), VotesDataStoreModule (upval), AgeRecommendationDataStoreModule (upval)
		Callback()
		HydrationSourcesModule()
		SduiDataBinderModule.updateDataStores({
			universe = {
				["1"] = withAliases({
					id = 1,
					name = "Game",
					root_place_id = 10,
					player_count = 5,
					total_up_votes = "9",
					total_down_votes = "1",
					game_age_display_name = "Minimal",
					game_minimum_age = 0,
					content_maturity = "minimal",
					promotional_text = "Promo",
					field_newer_than_our_proto = true
				})
			}
		})
		local _1, _12 = GameInfoDataStoreModule.get().get("1")
		ExpectFunction((_1.data(false))).toEqual({
			id = 1,
			name = "Game",
			rootPlaceId = 10,
			playerCount = 5,
			promotionalText = "Promo",
			field_newer_than_our_proto = true,
			fieldNewerThanOurProto = true
		})
		local _1_1, _12_1 = VotesDataStoreModule.get().get("1")
		ExpectFunction((_1_1.data(false))).toEqual({ upVotes = 9, downVotes = 1, rating = 90 })
		local _1_2, _12_2 = AgeRecommendationDataStoreModule.get().get("1")
		ExpectFunction((_1_2.data(false))).toEqual({
			displayName = "Minimal",
			minimumAge = 0,
			contentMaturity = "minimal"
		})
		ExpectFunction({ _12, _12_1, _12_2 }).toEqual({ true, true, true })
	end)
	ItFunction("SHOULD write Votes only a record carrying both counts", function()
		-- upvalues: Callback (upval), HydrationSourcesModule (upval), SduiDataBinderModule (upval), ExpectFunction (upval), VotesDataStoreModule (upval)
		Callback()
		HydrationSourcesModule()
		SduiDataBinderModule.updateDataStores({
			universe = { ["1"] = { totalUpVotes = "9", totalDownVotes = "1" } }
		}, false)
		SduiDataBinderModule.updateDataStores({ universe = { ["1"] = { totalUpVotes = "5" } } }, false)
		local _1, _ = VotesDataStoreModule.get().get("1")
		ExpectFunction((_1.data(false))).toEqual({ upVotes = 9, downVotes = 1, rating = 90 })
	end)
	ItFunction("SHOULD only fill each store from a stored copy, memory winning per field", function()
		-- upvalues: Callback (upval), HydrationSourcesModule (upval), SduiDataBinderModule (upval), GameInfoDataStoreModule (upval), ExpectFunction (upval), VotesDataStoreModule (upval), AgeRecommendationDataStoreModule (upval)
		Callback()
		HydrationSourcesModule()
		SduiDataBinderModule.updateDataStores({
			universe = {
				["1"] = {
					name = "Live",
					totalUpVotes = "9",
					totalDownVotes = "1",
					promotionalText = "Live"
				}
			}
		}, false)
		SduiDataBinderModule.updateDataStores({
			universe = {
				["1"] = {
					name = "Stored",
					description = "Stored",
					totalUpVotes = "1",
					totalDownVotes = "1",
					promotionalText = "Stored",
					summary = "Stored",
					gameAgeDisplayName = "Stored"
				}
			}
		}, true)
		local _1, _12 = GameInfoDataStoreModule.get().get("1")
		ExpectFunction((_1.data(false))).toEqual({
			name = "Live",
			description = "Stored",
			promotionalText = "Live",
			summary = "Stored"
		})
		ExpectFunction(_12).toBe(true)
		local _1_1, _ = VotesDataStoreModule.get().get("1")
		ExpectFunction((_1_1.data(false))).toEqual({ upVotes = 9, downVotes = 1, rating = 90 })
		local _1_2, _12_1 = AgeRecommendationDataStoreModule.get().get("1")
		ExpectFunction((_1_2.data(false))).toEqual({ displayName = "Stored" })
		ExpectFunction(_12_1).toBe(true)
	end)
	ItFunction("SHOULD keep an undeclared key across GameInfo's replacing fetch", function()
		-- upvalues: Callback (upval), HydrationSourcesModule (upval), SduiDataBinderModule (upval), GameInfoDataStoreModule (upval), ExpectFunction (upval)
		Callback()
		HydrationSourcesModule()
		SduiDataBinderModule.updateDataStores({
			universe = {
				["1"] = { id = 1, name = "Hydrated", futureField = "Kept" }
			}
		})
		GameInfoDataStoreModule.get().replaceMany({ ["1"] = { id = 1, name = "Fetched" } })
		local _1, _ = GameInfoDataStoreModule.get().get("1")
		ExpectFunction((_1.data(false))).toEqual({ id = 1, name = "Fetched", futureField = "Kept" })
	end)
end)
DescribeFunction("the universe split read", function()
	-- upvalues: ItFunction (copy), Callback (copy), HydrationSourcesModule (copy), SduiDataBinderModule (copy), withAliases (copy), ExpectFunction (copy)
	ItFunction("SHOULD read a renamed field from its home store under both spellings", function()
		-- upvalues: Callback (upval), HydrationSourcesModule (upval), SduiDataBinderModule (upval), withAliases (upval), ExpectFunction (upval)
		Callback()
		HydrationSourcesModule()
		SduiDataBinderModule.updateDataStores({
			universe = {
				["1"] = withAliases({
					root_place_id = 10,
					total_up_votes = "9",
					total_down_votes = "1",
					game_age_display_name = "Minimal",
					promotional_text = "Promo"
				})
			}
		})
		
		local function _(p4)
			-- upvalues: SduiDataBinderModule (upval)
			return (SduiDataBinderModule.getFieldValue("universe", { "universe", p4 }, "1", false, false))
		end
		
		ExpectFunction({
			SduiDataBinderModule.getFieldValue("universe", { "universe", "root_place_id" }, "1", false, false),
			SduiDataBinderModule.getFieldValue("universe", { "universe", "rootPlaceId" }, "1", false, false),
			SduiDataBinderModule.getFieldValue("universe", { "universe", "total_up_votes" }, "1", false, false),
			SduiDataBinderModule.getFieldValue("universe", { "universe", "totalUpVotes" }, "1", false, false),
			SduiDataBinderModule.getFieldValue("universe", { "universe", "game_age_display_name" }, "1", false, false),
			SduiDataBinderModule.getFieldValue("universe", { "universe", "gameAgeDisplayName" }, "1", false, false),
			SduiDataBinderModule.getFieldValue("universe", { "universe", "promotional_text" }, "1", false, false),
			(SduiDataBinderModule.getFieldValue("universe", { "universe", "promotionalText" }, "1", false, false))
		}).toEqual({
			10, 10, 9, 9, "Minimal", "Minimal", "Promo", "Promo"
		})
	end)
end)
DescribeFunction("a field only hydration fills", function()
	-- upvalues: ItFunction (copy), Callback (copy), HydrationSourcesModule (copy), SduiDataBinderModule (copy), withAliases (copy), ExpectFunction (copy), readBinding (copy), DataStatus (copy), GameInfoDataStoreModule (copy), SignalsModule (copy)
	ItFunction("SHOULD read Ready and absent for a universe hydrated without it", function()
		-- upvalues: Callback (upval), HydrationSourcesModule (upval), SduiDataBinderModule (upval), withAliases (upval), ExpectFunction (upval), readBinding (upval), DataStatus (upval)
		Callback()
		HydrationSourcesModule()
		SduiDataBinderModule.updateDataStores({
			universe = { ["1"] = withAliases({ id = 1, name = "Game" }) }
		})
		ExpectFunction((readBinding("summary", "1"))).toEqual({ sources = 2, status = DataStatus.Ready })
	end)
	ItFunction("SHOULD read Ready and absent for a universe fetched and never hydrated", function()
		-- upvalues: Callback (upval), HydrationSourcesModule (upval), GameInfoDataStoreModule (upval), readBinding (upval), ExpectFunction (upval), DataStatus (upval)
		Callback()
		HydrationSourcesModule()
		GameInfoDataStoreModule.get().updateMany({ ["555"] = { id = 555, name = "Fetched" } }, true)
		local RefundPolicyLearnMoreUrl = readBinding("refund_policy_learn_more_url", "555")
		ExpectFunction((readBinding("summary", "555"))).toEqual({ sources = 2, status = DataStatus.Ready })
		ExpectFunction({
			status = RefundPolicyLearnMoreUrl.status,
			sources = RefundPolicyLearnMoreUrl.sources
		}).toEqual({ sources = 3, status = DataStatus.Ready })
		ExpectFunction((string.find(RefundPolicyLearnMoreUrl.value, "help.roblox.com", 1, true))).never.toBeNil()
	end)
	ItFunction("SHOULD read NotReady after an identity reset and wake when the reload writes", function()
		-- upvalues: Callback (upval), HydrationSourcesModule (upval), SduiDataBinderModule (upval), withAliases (upval), SignalsModule (upval), ExpectFunction (upval), DataStatus (upval), readBinding (upval), GameInfoDataStoreModule (upval)
		local CallbackResult = Callback()
		CallbackResult.set.userId(1)
		HydrationSourcesModule()
		SduiDataBinderModule.updateDataStores({
			universe = {
				["1"] = withAliases({ id = 1, name = "Game", summary = "Before" }),
				["2"] = { id = 2 }
			}
		})
		local Computed = SignalsModule.createComputed(function(p4)
			-- upvalues: SduiDataBinderModule (upval)
			local UniverseFieldValue, UniverseFieldValue2 = SduiDataBinderModule.getFieldValue("universe", { "universe", "summary" }, "1", p4, false)
			
			return { value = UniverseFieldValue, status = UniverseFieldValue2 }
		end)
		local Computed1 = SignalsModule.createComputed(function(p4)
			-- upvalues: SduiDataBinderModule (upval)
			local UniverseFieldValue, UniverseFieldValue2 = SduiDataBinderModule.getFieldValue("universe", { "universe", "summary" }, "2", p4, false)
			
			return { value = UniverseFieldValue, status = UniverseFieldValue2 }
		end)
		ExpectFunction(Computed(false)).toEqual({ value = "Before", status = DataStatus.Ready })
		CallbackResult.set.userId(2)
		ExpectFunction((readBinding("summary", "1"))).toEqual({ sources = 2, status = DataStatus.NotReady })
		ExpectFunction({ Computed(false), Computed1(false) }).toEqual({
			{ status = DataStatus.NotReady },
			{ status = DataStatus.NotReady }
		})
		SduiDataBinderModule.updateDataStores({
			universe = { ["1"] = withAliases({ id = 1, summary = "After" }) }
		})
		GameInfoDataStoreModule.get().updateMany({ ["2"] = { id = 2, name = "Fetched" } }, true)
		ExpectFunction({ Computed(false), Computed1(false) }).toEqual({
			{ value = "After", status = DataStatus.Ready },
			{ status = DataStatus.Ready }
		})
	end)
end)
DescribeFunction("a fetchIfMissing read's fetch decision", function()
	-- upvalues: ItFunction (copy), Callback (copy), HydrationSourcesModule (copy), GameInfoDataStoreModule (copy), readBinding (copy), ExpectFunction (copy), DataStatus (copy), SduiDataBinderModule (copy), withAliases (copy)
	ItFunction("SHOULD never fetch a fresh GameInfo for a field its fetch never fills", function()
		-- upvalues: Callback (upval), HydrationSourcesModule (upval), GameInfoDataStoreModule (upval), readBinding (upval), ExpectFunction (upval), DataStatus (upval)
		local CallbackResult = Callback()
		CallbackResult.set.userId(1)
		local v1 = 0
		local v2 = nil
		CallbackResult.respond(function(p4)
			-- upvalues: v1 (ref), v2 (copy)
			if string.find(p4.url, "games.roblox.com/v1/games?", 1, true) then
				v1 += 1
			end
			return if v2 then { ok = false, status = 500, body = "", headers = {} } else {
				ok = true,
				status = 200,
				body = "{\"data\":[{\"id\":5,\"rootPlaceId\":50,\"name\":\"Fetched\"}]}",
				headers = {}
			}
		end)
		
		local function v51()
			-- upvalues: v1 (ref)
			return v1
		end
		
		HydrationSourcesModule()
		GameInfoDataStoreModule.get().updateMany({ ["5"] = { id = 5, name = "Fetched" } }, true)
		local Summary = readBinding("summary", "5", true)
		CallbackResult.advance(2)
		ExpectFunction({ read = Summary, requests = v51() }).toEqual({
			requests = 0,
			read = { sources = 2, status = DataStatus.Ready }
		})
	end)
	ItFunction("SHOULD fetch a hydrated GameInfo only for a missing field its fetch fills", function()
		-- upvalues: Callback (upval), HydrationSourcesModule (upval), SduiDataBinderModule (upval), withAliases (upval), readBinding (upval), ExpectFunction (upval), DataStatus (upval)
		local CallbackResult = Callback()
		CallbackResult.set.userId(1)
		local v1 = 0
		local v2 = nil
		CallbackResult.respond(function(p4)
			-- upvalues: v1 (ref), v2 (copy)
			if string.find(p4.url, "games.roblox.com/v1/games?", 1, true) then
				v1 += 1
			end
			return if v2 then { ok = false, status = 500, body = "", headers = {} } else {
				ok = true,
				status = 200,
				body = "{\"data\":[{\"id\":5,\"rootPlaceId\":50,\"name\":\"Fetched\"}]}",
				headers = {}
			}
		end)
		
		local function v56()
			-- upvalues: v1 (ref)
			return v1
		end
		
		HydrationSourcesModule()
		SduiDataBinderModule.updateDataStores({
			universe = { ["5"] = withAliases({ id = 5, root_place_id = 50 }) }
		})
		local Summary = readBinding("summary", "5", true)
		CallbackResult.advance(2)
		local AfterSummary = v56()
		local Name = readBinding("name", "5", true)
		CallbackResult.advance(2)
		ExpectFunction({
			summary = Summary,
			afterSummary = AfterSummary,
			nameStatus = Name.status,
			requests = v56()
		}).toEqual({
			afterSummary = 0,
			requests = 1,
			summary = { sources = 2, status = DataStatus.Ready },
			nameStatus = DataStatus.NotReady
		})
		ExpectFunction(readBinding("name", "5", true).value).toBe("Fetched")
	end)
	ItFunction("SHOULD fetch a universe the client does not hold, then read the field Ready and absent", function()
		-- upvalues: Callback (upval), HydrationSourcesModule (upval), readBinding (upval), ExpectFunction (upval), DataStatus (upval)
		local CallbackResult = Callback()
		CallbackResult.set.userId(1)
		local v1 = 0
		local v2 = nil
		CallbackResult.respond(function(p4)
			-- upvalues: v1 (ref), v2 (copy)
			if string.find(p4.url, "games.roblox.com/v1/games?", 1, true) then
				v1 += 1
			end
			return if v2 then { ok = false, status = 500, body = "", headers = {} } else {
				ok = true,
				status = 200,
				body = "{\"data\":[{\"id\":5,\"rootPlaceId\":50,\"name\":\"Fetched\"}]}",
				headers = {}
			}
		end)
		
		local function v63()
			-- upvalues: v1 (ref)
			return v1
		end
		
		HydrationSourcesModule()
		local Summary = readBinding("summary", "5", true)
		CallbackResult.advance(2)
		ExpectFunction({
			before = Summary.status,
			after = readBinding("summary", "5", true),
			requests = v63()
		}).toEqual({
			requests = 1,
			before = DataStatus.NotReady,
			after = { sources = 2, status = DataStatus.Ready }
		})
	end)
	ItFunction("SHOULD fetch for an undeclared key only a universe the client does not hold", function()
		-- upvalues: Callback (upval), HydrationSourcesModule (upval), SduiDataBinderModule (upval), readBinding (upval), ExpectFunction (upval), DataStatus (upval)
		local CallbackResult = Callback()
		CallbackResult.set.userId(1)
		local v1 = 0
		local v2 = nil
		CallbackResult.respond(function(p4)
			-- upvalues: v1 (ref), v2 (copy)
			if string.find(p4.url, "games.roblox.com/v1/games?", 1, true) then
				v1 += 1
			end
			return if v2 then { ok = false, status = 500, body = "", headers = {} } else {
				ok = true,
				status = 200,
				body = "{\"data\":[{\"id\":5,\"rootPlaceId\":50,\"name\":\"Fetched\"}]}",
				headers = {}
			}
		end)
		
		local function v68()
			-- upvalues: v1 (ref)
			return v1
		end
		
		HydrationSourcesModule()
		SduiDataBinderModule.updateDataStores({
			universe = { ["1"] = { id = 1, futureField = "Hydrated" } }
		})
		local FutureField = readBinding("futureField", "1", true)
		CallbackResult.advance(2)
		local HeldRequests = v68()
		local FutureField1 = readBinding("futureField", "5", true)
		CallbackResult.advance(2)
		local FutureField2 = readBinding("futureField", "5", true)
		ExpectFunction({
			held = { FutureField.value, FutureField.status },
			heldRequests = HeldRequests,
			before = FutureField1.status,
			after = { FutureField2.value, FutureField2.status },
			requests = v68()
		}).toEqual({
			heldRequests = 0,
			requests = 1,
			held = { "Hydrated", DataStatus.Ready },
			before = DataStatus.NotReady,
			after = { nil, DataStatus.Ready }
		})
	end)
	ItFunction("SHOULD fetch a universe the client does not hold for the refund link, then derive it", function()
		-- upvalues: Callback (upval), HydrationSourcesModule (upval), readBinding (upval), ExpectFunction (upval), DataStatus (upval)
		local CallbackResult = Callback()
		CallbackResult.set.userId(1)
		local v1 = 0
		local v2 = nil
		CallbackResult.respond(function(p4)
			-- upvalues: v1 (ref), v2 (copy)
			if string.find(p4.url, "games.roblox.com/v1/games?", 1, true) then
				v1 += 1
			end
			return if v2 then { ok = false, status = 500, body = "", headers = {} } else {
				ok = true,
				status = 200,
				body = "{\"data\":[{\"id\":5,\"rootPlaceId\":50,\"name\":\"Fetched\"}]}",
				headers = {}
			}
		end)
		
		local function v76()
			-- upvalues: v1 (ref)
			return v1
		end
		
		HydrationSourcesModule()
		local RefundPolicyLearnMoreUrl = readBinding("refund_policy_learn_more_url", "5", true)
		CallbackResult.advance(2)
		local RefundPolicyLearnMoreUrl1 = readBinding("refund_policy_learn_more_url", "5", true)
		ExpectFunction({
			before = RefundPolicyLearnMoreUrl.status,
			after = RefundPolicyLearnMoreUrl1.status,
			requests = v76()
		}).toEqual({
			requests = 1,
			before = DataStatus.NotReady,
			after = DataStatus.Ready
		})
		ExpectFunction((string.find(RefundPolicyLearnMoreUrl1.value, "help.roblox.com", 1, true))).never.toBeNil()
	end)
	ItFunction("SHOULD read Failed for an undeclared key and the refund link when the fetch fails", function()
		-- upvalues: Callback (upval), HydrationSourcesModule (upval), readBinding (upval), ExpectFunction (upval), DataStatus (upval)
		local CallbackResult = Callback()
		CallbackResult.set.userId(1)
		local v1 = 0
		local v2 = true
		CallbackResult.respond(function(p4)
			-- upvalues: v1 (ref), v2 (copy)
			if string.find(p4.url, "games.roblox.com/v1/games?", 1, true) then
				v1 += 1
			end
			return if v2 then { ok = false, status = 500, body = "", headers = {} } else {
				ok = true,
				status = 200,
				body = "{\"data\":[{\"id\":5,\"rootPlaceId\":50,\"name\":\"Fetched\"}]}",
				headers = {}
			}
		end)
		
		local function v82()
			-- upvalues: v1 (ref)
			return v1
		end
		
		HydrationSourcesModule()
		readBinding("futureField", "5", true)
		readBinding("refund_policy_learn_more_url", "5", true)
		CallbackResult.advance(2)
		local Callback1 = ExpectFunction
		local config = {
			futureField = readBinding("futureField", "5", true).status,
			refund = readBinding("refund_policy_learn_more_url", "5", true).status,
			requests = v82()
		}
		Callback1(config).toEqual({
			requests = 1,
			futureField = DataStatus.Failed,
			refund = DataStatus.Failed
		})
	end)
end)
DescribeFunction("a mounted universe binding", function()
	-- upvalues: SignalsModule (copy), SduiDataBinderModule (copy), ItFunction (copy), Callback (copy), HydrationSourcesModule (copy), ExpectFunction (copy), DataStatus (copy), withAliases (copy)
	local function mount(p4, p5)
		-- upvalues: SignalsModule (upval), SduiDataBinderModule (upval)
		local Computed: (any) -> () = SignalsModule.createComputed(function(p6)
			-- upvalues: SduiDataBinderModule (upval), p4 (copy), p5 (copy)
			local UniverseFieldValue, UniverseFieldValue2 = SduiDataBinderModule.getFieldValue("universe", { "universe", p4 }, p5, p6, false)
			
			return { value = UniverseFieldValue, status = UniverseFieldValue2 }
		end)
		Computed(false)
		
		return function()
			-- upvalues: Computed (copy)
			return Computed(false)
		end
	end
	
	ItFunction("SHOULD wake when the universe lands and again when the fields only hydration fills land later", function()
		-- upvalues: Callback (upval), HydrationSourcesModule (upval), mount (copy), ExpectFunction (upval), DataStatus (upval), SduiDataBinderModule (upval), withAliases (upval)
		Callback()
		HydrationSourcesModule()
		local Summary = mount("summary", "1")
		local RefundPolicyLearnMoreUrl = mount("refund_policy_learn_more_url", "1")
		ExpectFunction({ Summary().status, RefundPolicyLearnMoreUrl().status }).toEqual({ DataStatus.NotReady, DataStatus.NotReady })
		SduiDataBinderModule.updateDataStores({
			universe = { ["1"] = withAliases({ id = 1, name = "Game" }) }
		})
		ExpectFunction(Summary()).toEqual({ status = DataStatus.Ready })
		ExpectFunction((string.find(RefundPolicyLearnMoreUrl().value, "help.roblox.com", 1, true))).never.toBeNil()
		SduiDataBinderModule.updateDataStores({
			universe = {
				["1"] = withAliases({ summary = "Summary", refund_article_id = "12345" })
			}
		})
		ExpectFunction(Summary()).toEqual({ value = "Summary", status = DataStatus.Ready })
		ExpectFunction((string.find(RefundPolicyLearnMoreUrl().value, "articles/12345", 1, true))).never.toBeNil()
	end)
	ItFunction("SHOULD wake for a payload with no id, refund-only or Votes-only", function()
		-- upvalues: Callback (upval), HydrationSourcesModule (upval), mount (copy), SduiDataBinderModule (upval), ExpectFunction (upval), DataStatus (upval)
		Callback()
		HydrationSourcesModule()
		local RefundPolicyLearnMoreUrl = mount("refund_policy_learn_more_url", "1")
		local RefundPolicyLearnMoreUrl1 = mount("refund_policy_learn_more_url", "2")
		local Summary = mount("summary", "2")
		SduiDataBinderModule.updateDataStores({
			universe = {
				["1"] = { refundArticleId = "12345" },
				["2"] = { totalUpVotes = "9", totalDownVotes = "1" }
			}
		})
		ExpectFunction((string.find(RefundPolicyLearnMoreUrl().value, "articles/12345", 1, true))).never.toBeNil()
		ExpectFunction((string.find(RefundPolicyLearnMoreUrl1().value, "help.roblox.com", 1, true))).never.toBeNil()
		ExpectFunction(Summary()).toEqual({ status = DataStatus.Ready })
	end)
end)