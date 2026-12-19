local AppSdui = script:FindFirstAncestor("AppSdui")
local Parent = AppSdui.Parent
local DataStatus = require(Parent.Data.DataStatus).DataStatus
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local GameInfoDataStoreModule = require(Parent.Games.Generated.DataStores.GameInfoDataStore)
local SduiDataBinderModule = require(Parent.SduiBuilder.SduiDataBinder)
local UniverseModule = require(AppSdui.HydrationExtensions.Universe)
local HydrationSourcesModule = require(AppSdui.Generated.HydrationSources)
local VotesDataStoreModule = require(Parent.Games.Generated.DataStores.VotesDataStore)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)

local function setup(Bodies)
	-- upvalues: Callback (copy)
	local CallbackResult = Callback()
	CallbackResult.set.userId(1)
	local List = {}
	CallbackResult.respond(function(p1)
		-- upvalues: List (copy), Bodies (copy)
		table.insert(List, p1.url)
		
		for i, body in Bodies do
			if string.find(p1.url, i, 1, true) then
				return { ok = true, status = 200, body = body, headers = {} }
			end
		end
		return { ok = false, status = 404, body = "", headers = {} }
	end)
	
	return CallbackResult, List
end

DescribeFunction("universe hydration source", function()
	-- upvalues: ItFunction (copy), setup (copy), HydrationSourcesModule (copy), SduiDataBinderModule (copy), UniverseModule (copy), ExpectFunction (copy), VotesDataStoreModule (copy), GameInfoDataStoreModule (copy), DataStatus (copy)
	ItFunction("derives the refund policy link from the article id the universe write leaves in GameInfo", function()
		-- upvalues: setup (upval), HydrationSourcesModule (upval), SduiDataBinderModule (upval), UniverseModule (upval), ExpectFunction (upval)
		local _, SetupResult2 = setup({})
		HydrationSourcesModule()
		SduiDataBinderModule.updateDataStores({ universe = { ["1"] = { refundArticleId = "12345" } } })
		local _1 = UniverseModule.resolveField({ "universe", "refund_policy_learn_more_url" }, "1", false, true)
		ExpectFunction((string.find(_1, "help.roblox.com", 1, true))).never.toBeNil()
		ExpectFunction((string.find(_1, "articles/12345", 1, true))).never.toBeNil()
		ExpectFunction((UniverseModule.resolveField({ "universe", "refund_policy_learn_more_url" }, "2", false, true))).toBeNil()
		ExpectFunction(SetupResult2).toEqual({})
	end)
	ItFunction("derives the help center link for a held universe without a refund article id", function()
		-- upvalues: setup (upval), HydrationSourcesModule (upval), SduiDataBinderModule (upval), UniverseModule (upval), ExpectFunction (upval)
		local _, SetupResult2 = setup({})
		HydrationSourcesModule()
		SduiDataBinderModule.updateDataStores({
			universe = {
				["3"] = { name = "Game" },
				["4"] = { totalUpVotes = "9", totalDownVotes = "1" }
			}
		})
		
		for _, value in { "3", "4" } do
			local ResolveFieldResult = UniverseModule.resolveField({ "universe", "refund_policy_learn_more_url" }, value, false, true)
			ExpectFunction((string.find(ResolveFieldResult, "help.roblox.com", 1, true))).never.toBeNil()
			ExpectFunction((string.find(ResolveFieldResult, "articles/", 1, true))).toBeNil()
		end
		ExpectFunction(SetupResult2).toEqual({})
	end)
	ItFunction("reads the rating texts from the Votes store the universe write fills, without fetching", function()
		-- upvalues: setup (upval), HydrationSourcesModule (upval), SduiDataBinderModule (upval), ExpectFunction (upval), VotesDataStoreModule (upval), UniverseModule (upval)
		local _, SetupResult2 = setup({})
		HydrationSourcesModule()
		SduiDataBinderModule.updateDataStores({
			universe = {
				["1"] = { totalUpVotes = "9", totalDownVotes = "1" },
				["2"] = { totalUpVotes = "4" }
			}
		})
		ExpectFunction(VotesDataStoreModule.get().get("1").data(false)).toEqual({ upVotes = 9, downVotes = 1, rating = 90 })
		ExpectFunction(VotesDataStoreModule.get().get("2").data(false)).toBeNil()
		ExpectFunction((UniverseModule.resolveField({ "universe", "rating_text_formatted_brief" }, "1", false, true))).toBe("90%")
		ExpectFunction((UniverseModule.resolveField({ "universe", "rating_text_no_percent" }, "2", false, true))).toBe("--")
		ExpectFunction(SetupResult2).toEqual({})
	end)
	ItFunction("resolves icon and largeIcon from the icon stores, fetching even without client_fetch", function()
		-- upvalues: setup (upval), UniverseModule (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2 = setup({
			["size=150x150"] = "{\"data\":[{\"targetId\":1,\"state\":\"Completed\",\"imageUrl\":\"small.png\"}]}",
			["size=512x512"] = "{\"data\":[{\"targetId\":1,\"state\":\"Completed\",\"imageUrl\":\"large.png\"}]}"
		})
		UniverseModule.resolveField({ "universe", "icon" }, "1", false, false)
		UniverseModule.resolveField({ "universe", "largeIcon" }, "1", false, false)
		SetupResult.advance(0)
		ExpectFunction(#SetupResult2).toBe(2)
		ExpectFunction((UniverseModule.resolveField({ "universe", "icon" }, "1", false, false))).toBe("small.png")
		ExpectFunction((UniverseModule.resolveField({ "universe", "largeIcon" }, "1", false, false))).toBe("large.png")
	end)
	ItFunction("with fetchIfMissing, fetches only for a missing field of a universe that needs refresh", function()
		-- upvalues: setup (upval), GameInfoDataStoreModule (upval), UniverseModule (upval), ExpectFunction (upval), DataStatus (upval)
		local SetupResult, SetupResult2 = setup({
			["v1/games?"] = "{\"data\":[{\"id\":7,\"rootPlaceId\":70,\"name\":\"Fetched\"}]}"
		})
		GameInfoDataStoreModule.get().updateMany({ ["7"] = { name = "Hydrated" } }, false)
		local _7, _72 = UniverseModule.resolveField({ "universe", "name" }, "7", false, true)
		ExpectFunction(_7).toBe("Hydrated")
		ExpectFunction(_72).toBe(DataStatus.Ready)
		SetupResult.advance(1)
		ExpectFunction(SetupResult2).toEqual({})
		local _7_1, _72_1 = UniverseModule.resolveField({ "universe", "description" }, "7", false, true)
		ExpectFunction(_7_1).toBeNil()
		ExpectFunction(_72_1).toBe(DataStatus.NotReady)
		SetupResult.advance(1)
		ExpectFunction(SetupResult2).toEqual({ "https://games.roblox.com/v1/games?universeIds=7" })
		local _8, _82 = UniverseModule.resolveField({ "universe", "description" }, "8", false, false)
		ExpectFunction(_8).toBeNil()
		ExpectFunction(_82).toBe(DataStatus.NotReady)
	end)
end)