local Games = script:FindFirstAncestor("Games")
local Parent = Games.Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local GameMediaDataStoreModule = require(Games.Generated.DataStores.GameMediaDataStore)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)
DescribeFunction("GameMedia fetch", function()
	-- upvalues: ItFunction (copy), Callback (copy), GameMediaDataStoreModule (copy), ExpectFunction (copy)
	ItFunction("keeps the items with an image id in order", function()
		-- upvalues: Callback (upval), GameMediaDataStoreModule (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		CallbackResult.set.userId(1)
		local List = {}
		CallbackResult.respond(function(p1)
			-- upvalues: List (copy)
			table.insert(List, p1.url)
			
			return {
				ok = true,
				status = 200,
				body = "{\"data\":[{\"imageId\":5,\"assetTypeId\":1},{\"videoHash\":\"h\",\"assetTypeId\":33},{\"imageId\":\"6\",\"videoId\":7,\"assetTypeId\":62}]}",
				headers = {}
			}
		end)
		local _42AndFetch = GameMediaDataStoreModule.get().getAndFetch("42")
		CallbackResult.advance(0)
		ExpectFunction(List).toEqual({ "https://games.roblox.com/v2/games/42/media" })
		ExpectFunction(_42AndFetch.data(false)).toEqual({
			items = {
				{ imageId = 5, assetTypeId = 1 },
				{ imageId = "6", assetTypeId = 62, videoId = 7 }
			}
		})
	end)
end)