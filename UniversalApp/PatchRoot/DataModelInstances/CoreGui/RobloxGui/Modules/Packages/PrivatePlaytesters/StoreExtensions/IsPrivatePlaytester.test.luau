local PrivatePlaytesters = script:FindFirstAncestor("PrivatePlaytesters")
local Parent = PrivatePlaytesters.Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local IsPrivatePlaytesterDataStoreModule = require(PrivatePlaytesters.Generated.DataStores.IsPrivatePlaytesterDataStore)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)
DescribeFunction("IsPrivatePlaytester fetch", function()
	-- upvalues: ItFunction (copy), Callback (copy), IsPrivatePlaytesterDataStoreModule (copy), ExpectFunction (copy)
	ItFunction("requests the universe's playtester status", function()
		-- upvalues: Callback (upval), IsPrivatePlaytesterDataStoreModule (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		CallbackResult.set.userId(1)
		local List = {}
		CallbackResult.respond(function(p1)
			-- upvalues: List (copy)
			table.insert(List, p1.url)
			
			return {
				ok = true,
				status = 200,
				body = "{\"isPlaytester\":true}",
				headers = {}
			}
		end)
		local _42AndFetch = IsPrivatePlaytesterDataStoreModule.get().getAndFetch("42")
		CallbackResult.advance(0)
		ExpectFunction(List).toEqual({
			"https://apis.roblox.com/universes/v1/universes/42/is-private-playtester"
		})
		ExpectFunction(_42AndFetch.data(false)).toEqual({ isPlaytester = true })
	end)
end)