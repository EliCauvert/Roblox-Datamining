local Games = script:FindFirstAncestor("Games")
local Parent = Games.Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local GamePassDataStoreModule = require(Games.Generated.DataStores.GamePassDataStore)
local UniverseGamePassesDataStoreModule = require(Games.Generated.DataStores.UniverseGamePassesDataStore)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)
DescribeFunction("UniverseGamePasses fetch", function()
	-- upvalues: ItFunction (copy), Callback (copy), UniverseGamePassesDataStoreModule (copy), ExpectFunction (copy), GamePassDataStoreModule (copy)
	ItFunction("fills the pass store and keeps the ordered pass ids", function()
		-- upvalues: Callback (upval), UniverseGamePassesDataStoreModule (upval), ExpectFunction (upval), GamePassDataStoreModule (upval)
		local CallbackResult = Callback()
		CallbackResult.set.userId(1)
		local List = {}
		CallbackResult.respond(function(p1)
			-- upvalues: List (copy)
			table.insert(List, p1.url)
			
			return {
				ok = true,
				status = 200,
				body = "{\"gamePasses\":[{\"id\":30,\"displayName\":\"VIP\",\"price\":100},{\"id\":10,\"displayName\":\"Boost\"}]}",
				headers = {}
			}
		end)
		local _42AndFetch = UniverseGamePassesDataStoreModule.get().getAndFetch("42")
		CallbackResult.advance(0)
		ExpectFunction(List).toEqual({
			"https://apis.roblox.com/game-passes/v1/universes/42/game-passes?pageSize=50&passView=Full"
		})
		ExpectFunction(_42AndFetch.data(false)).toEqual({ passIds = { "30", "10" } })
		ExpectFunction(GamePassDataStoreModule.get().get("30").data(false)).toEqual({ id = 30, displayName = "VIP", price = 100 })
		ExpectFunction(GamePassDataStoreModule.get().get("10").data(false)).toEqual({ id = 10, displayName = "Boost" })
	end)
	ItFunction("joins a refetched pass id list into the cached one by index", function()
		-- upvalues: Callback (upval), UniverseGamePassesDataStoreModule (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		CallbackResult.set.userId(1)
		local Body = "{\"gamePasses\":[{\"id\":30},{\"id\":10}]}"
		CallbackResult.respond(function(_)
			-- upvalues: Body (ref)
			return { ok = true, status = 200, body = Body, headers = {} }
		end)
		local GetResult = UniverseGamePassesDataStoreModule.get()
		local _42AndFetch = GetResult.getAndFetch("42")
		CallbackResult.advance(0)
		Body = "{\"gamePasses\":[{\"id\":20}]}"
		GetResult.fetch("42")
		CallbackResult.advance(0)
		ExpectFunction(_42AndFetch.data(false)).toEqual({ passIds = { "20", "10" } })
	end)
	ItFunction("writes no pass for a response that arrives after the user changed", function()
		-- upvalues: Callback (upval), UniverseGamePassesDataStoreModule (upval), ExpectFunction (upval), GamePassDataStoreModule (upval)
		local CallbackResult = Callback()
		CallbackResult.set.userId(1)
		CallbackResult.respond(function(_)
			return {
				ok = true,
				status = 200,
				body = "{\"gamePasses\":[{\"id\":30,\"displayName\":\"VIP\"}]}",
				headers = {}
			}
		end)
		local HoldResult: () -> () = CallbackResult.hold()
		UniverseGamePassesDataStoreModule.get().getAndFetch("42")
		CallbackResult.advance(0)
		CallbackResult.set.userId(2)
		HoldResult()
		CallbackResult.advance(0)
		ExpectFunction(GamePassDataStoreModule.get().get("30").data(false)).toBeNil()
	end)
	ItFunction("keeps the pass ids in memory when a stored copy fills", function()
		-- upvalues: Callback (upval), UniverseGamePassesDataStoreModule (upval), ExpectFunction (upval)
		Callback()
		local GetResult = UniverseGamePassesDataStoreModule.get()
		GetResult.update("42", { passIds = { "30", "10" } }, false)
		GetResult.fillMany({ ["42"] = { passIds = { "20" } } })
		ExpectFunction(GetResult.get("42").data(false)).toEqual({ passIds = { "30", "10" } })
	end)
end)