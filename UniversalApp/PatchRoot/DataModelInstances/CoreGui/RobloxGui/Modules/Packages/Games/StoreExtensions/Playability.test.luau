local Games = script:FindFirstAncestor("Games")
local Parent = Games.Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local PlayabilityDataStoreModule = require(Games.Generated.DataStores.PlayabilityDataStore)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)
DescribeFunction("Playability fetch", function()
	-- upvalues: ItFunction (copy), Callback (copy), PlayabilityDataStoreModule (copy), ExpectFunction (copy)
	ItFunction("requests the ids in one batch and keys the records by universe id", function()
		-- upvalues: Callback (upval), PlayabilityDataStoreModule (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		CallbackResult.set.userId(1)
		local List = {}
		CallbackResult.respond(function(p1)
			-- upvalues: List (copy)
			table.insert(List, p1.url)
			
			return {
				ok = true,
				status = 200,
				body = "[{\"universeId\":1,\"isPlayable\":true},{\"universeId\":2,\"isPlayable\":false,\"playabilityStatus\":\"UnderReview\"}]",
				headers = {}
			}
		end)
		local GetResult = PlayabilityDataStoreModule.get()
		local _1AndFetch = GetResult.getAndFetch("1")
		local _2AndFetch = GetResult.getAndFetch("2")
		CallbackResult.advance(1)
		ExpectFunction(#List).toBe(1)
		ExpectFunction((string.sub(List[1], 1, 74))).toBe("https://games.roblox.com/v1/games/multiget-playability-status?universeIds=")
		ExpectFunction(_1AndFetch.data(false)).toEqual({ isPlayable = true })
		ExpectFunction(_2AndFetch.data(false)).toEqual({ isPlayable = false, playabilityStatus = "UnderReview" })
	end)
	ItFunction("keeps the play button's fields only in the shapes lua-apps checks", function()
		-- upvalues: Callback (upval), PlayabilityDataStoreModule (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		CallbackResult.set.userId(1)
		CallbackResult.respond(function()
			return {
				ok = true,
				status = 200,
				body = "[{\"universeId\":1,\"isPlayable\":false,\"unplayableDisplayText\":\"Soon\",\"demoModeAvailable\":\"yes\",\"privatePlaytestInfo\":{\"isPlayable\":true},\"playableUxTreatment\":{\"treatment\":1}}]",
				headers = {}
			}
		end)
		local _1AndFetch = PlayabilityDataStoreModule.get().getAndFetch("1")
		CallbackResult.advance(1)
		ExpectFunction(_1AndFetch.data(false)).toEqual({
			isPlayable = false,
			unplayableDisplayText = "Soon",
			privatePlaytestInfo = { isPlayable = true }
		})
	end)
end)