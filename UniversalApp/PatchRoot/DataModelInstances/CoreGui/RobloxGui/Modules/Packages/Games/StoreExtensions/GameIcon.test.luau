local Games = script:FindFirstAncestor("Games")
local Parent = Games.Parent
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local GamesExperimentsModule = require(Games.Generated.GamesExperiments)
local GameIconDataStoreModule = require(Games.Generated.DataStores.GameIconDataStore)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)

local function fetchedUrl(p1)
	-- upvalues: Callback (copy), GamesExperimentsModule (copy), GameIconDataStoreModule (copy), ExpectFunction (copy)
	local CallbackResult = Callback()
	CallbackResult.set.userId(1)
	
	function CallbackResult.experiments.variant(Layer, p2): boolean
		-- upvalues: p1 (copy), GamesExperimentsModule (upval)
		return p1 and (Layer == GamesExperimentsModule.ServeThumbnailsFromEdge.layer and p2 == "get_gamesicons_from_edge")
	end
	
	local List = {}
	CallbackResult.respond(function(p2)
		-- upvalues: List (copy)
		table.insert(List, p2.url)
		
		return {
			ok = true,
			status = 200,
			body = "{\"data\":[]}",
			headers = {}
		}
	end)
	GameIconDataStoreModule.get().getAndFetch("42")
	CallbackResult.advance(0)
	ExpectFunction(CallbackResult.recorded.exposures).toEqual({})
	
	return List[1]
end

DescribeFunction("GameIcon fetch", function()
	-- upvalues: ItFunction (copy), Callback (copy), GameIconDataStoreModule (copy), ExpectFunction (copy), DefaultHostFlagsModule (copy), fetchedUrl (copy)
	ItFunction("drops icons whose state is Pending", function()
		-- upvalues: Callback (upval), GameIconDataStoreModule (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		CallbackResult.set.userId(1)
		CallbackResult.respond(function()
			return {
				ok = true,
				status = 200,
				body = "{\"data\":[{\"targetId\":42,\"state\":\"Pending\",\"imageUrl\":\"p\"},{\"targetId\":43,\"state\":\"Completed\",\"imageUrl\":\"c\"}]}",
				headers = {}
			}
		end)
		local _42AndFetch = GameIconDataStoreModule.get().getAndFetch("42")
		local _43AndFetch = GameIconDataStoreModule.get().getAndFetch("43")
		CallbackResult.advance(0)
		ExpectFunction(_42AndFetch.data(false)).toBeNil()
		local DataResult = _43AndFetch.data(false)
		ExpectFunction(if DataResult then DataResult.url else nil).toBe("c")
	end)
	ItFunction("reads icons from the thumbnails host by default, the delivery host when forced by flag", function()
		-- upvalues: DefaultHostFlagsModule (upval), ExpectFunction (upval), fetchedUrl (upval)
		ExpectFunction((fetchedUrl(false))).toMatch(`^https://{if DefaultHostFlagsModule().FFlagForceGetGameIconsFromThumbnailsDeliveryApi then "thumbnailsdelivery" else "thumbnails"}%.roblox%.com/v1/games/icons`)
	end)
	ItFunction("reads icons from the thumbnails delivery host when the edge parameter is on", function()
		-- upvalues: ExpectFunction (upval), fetchedUrl (upval)
		ExpectFunction((fetchedUrl(true))).toMatch("^https://thumbnailsdelivery%.roblox%.com/v1/games/icons")
	end)
end)