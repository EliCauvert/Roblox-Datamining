local AppSdui = script:FindFirstAncestor("AppSdui")
local Parent = AppSdui.Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEach = JestGlobalsModule.afterEach
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it
local CryoModule = require(Parent.Cryo)
local GameInfoDataStoreModule = require(Parent.Games.Generated.DataStores.GameInfoDataStore)
local SduiDataBinderModule = require(Parent.SduiBuilder.SduiDataBinder)
local UserVoteDataStoreModule = require(Parent.Games.Generated.DataStores.UserVoteDataStore)
local VotesDataStoreModule = require(Parent.Games.Generated.DataStores.VotesDataStore)
local GetContentSourcesModule = require(Parent.SduiBuilder.getContentSources)
local HydrationSourcesModule = require(AppSdui.Generated.HydrationSources)
local Callback = FakeRuntimeHostsModule(AfterEach)
ItFunction("SHOULD write and read back a record for every content type", function()
	-- upvalues: Callback (copy), HydrationSourcesModule (copy), GetContentSourcesModule (copy), ExpectFunction (copy)
	Callback()
	HydrationSourcesModule()
	local ContentSources = GetContentSourcesModule.getContentSources()
	ExpectFunction(#ContentSources.keys()).toBeGreaterThan(0)
	
	for _, Marker in ContentSources.keys() do
		local HydrationSource = GetContentSourcesModule.getHydrationSource(Marker)
		ExpectFunction(HydrationSource).never.toBeNil()
		local WriteFunction: (any) -> () = HydrationSource.write
		ExpectFunction(WriteFunction).never.toBeNil()
		WriteFunction({ probe = { marker = Marker } })
		local ResolveFieldFunction = HydrationSource.resolveField
		
		if Marker == "universe" then
			ExpectFunction((ResolveFieldFunction({ Marker, "marker" }, "probe", false, false))).toBe(Marker)
		else
			local Probe = HydrationSource.read("probe", false)
			ExpectFunction(Probe).never.toBeNil()
			ExpectFunction(Probe.data(false).marker).toBe(Marker)
		end
	end
end)
ItFunction("SHOULD fill the Votes store from a universe stored copy, never overwriting live counts", function()
	-- upvalues: Callback (copy), HydrationSourcesModule (copy), SduiDataBinderModule (copy), ExpectFunction (copy), GameInfoDataStoreModule (copy), VotesDataStoreModule (copy)
	Callback()
	HydrationSourcesModule()
	SduiDataBinderModule.updateDataStores({
		universe = { ["1"] = { totalUpVotes = "100", totalDownVotes = "10" } }
	}, false)
	SduiDataBinderModule.updateDataStores({
		universe = {
			["1"] = { totalUpVotes = "50", totalDownVotes = "5" },
			["2"] = { totalUpVotes = "7", totalDownVotes = "2" }
		}
	}, true)
	ExpectFunction(GameInfoDataStoreModule.get().get("1").data(false)).toEqual({})
	ExpectFunction(VotesDataStoreModule.get().get("1").data(false)).toEqual({ upVotes = 100, downVotes = 10, rating = 90 })
	local _2, _22 = VotesDataStoreModule.get().get("2")
	ExpectFunction(_2.data(false)).toEqual({ upVotes = 7, downVotes = 2, rating = 77 })
	ExpectFunction(_22).toBe(true)
end)
ItFunction("SHOULD keep a field a live write deleted deleted when a stored copy fills through the generated source", function()
	-- upvalues: Callback (copy), HydrationSourcesModule (copy), SduiDataBinderModule (copy), CryoModule (copy), UserVoteDataStoreModule (copy), ExpectFunction (copy)
	Callback()
	HydrationSourcesModule()
	SduiDataBinderModule.updateDataStores({
		universeUserVote = { ["1"] = { userVote = true, canVote = true } }
	}, false)
	UserVoteDataStoreModule.get().updateMany({ ["1"] = { userVote = CryoModule.None } })
	SduiDataBinderModule.updateDataStores({
		universeUserVote = {
			["1"] = {
				userVote = false,
				canVote = false,
				reasonForNotVoteable = "stored"
			}
		}
	}, true)
	ExpectFunction(UserVoteDataStoreModule.get().get("1").data(false)).toEqual({ canVote = true, reasonForNotVoteable = "stored" })
end)