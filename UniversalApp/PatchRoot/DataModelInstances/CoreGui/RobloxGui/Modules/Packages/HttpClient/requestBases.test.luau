local Parent = script:FindFirstAncestor("HttpClient").Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local BuildRequestModule = require(script.Parent.buildRequest)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local GetServiceFunction = game.GetService
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)
local BaseUrl = "https://www.roblox.com/"
Jest.spyOn(game, "GetService").mockImplementation(function(_, p1)
	-- upvalues: BaseUrl (ref), GetServiceFunction (copy)
	return if p1 == "ContentProvider" then { BaseUrl = BaseUrl } else GetServiceFunction(game, p1)
end)
DescribeFunction("request bases", function()
	-- upvalues: ItFunction (copy), BaseUrl (ref), Callback (copy), ExpectFunction (copy), BuildRequestModule (copy)
	ItFunction("SHOULD build each base from the engine's base URL", function()
		-- upvalues: BaseUrl (upval), Callback (upval), ExpectFunction (upval), BuildRequestModule (upval)
		BaseUrl = "https://www.sitetest1.robloxlabs.com/"
		Callback()
		ExpectFunction(BuildRequestModule.requestUrl("apis", "/charts-api/v1/charts-page")).toBe("https://apis.sitetest1.robloxlabs.com/charts-api/v1/charts-page")
		ExpectFunction(BuildRequestModule.requestUrl("thumbnailsDelivery", "/v1/assets")).toBe("https://thumbnailsdelivery.sitetest1.robloxlabs.com/v1/assets")
		ExpectFunction(BuildRequestModule.requestUrl("notifications", "/v2/stream-notifications/unread-count")).toBe("https://notifications.sitetest1.robloxlabs.com/v2/stream-notifications/unread-count")
	end)
	ItFunction("SHOULD build an SDUI request's URL from its definition's base", function()
		-- upvalues: BaseUrl (upval), Callback (upval), ExpectFunction (upval), BuildRequestModule (upval)
		BaseUrl = "https://www.roblox.com/"
		Callback()
		ExpectFunction(BuildRequestModule.sduiRequestUrl({
			base = "apis",
			path = "/discovery-api/omni-recommendation"
		})).toBe("https://apis.roblox.com/discovery-api/omni-recommendation")
	end)
	ItFunction("SHOULD refuse a definition that has no base (an origin request, which lplat refuses on SDUI)", function()
		-- upvalues: Callback (upval), ExpectFunction (upval), BuildRequestModule (upval)
		Callback()
		local config = { origin = "origin", path = "/templates" }
		ExpectFunction(function()
			-- upvalues: BuildRequestModule (upval), config (copy)
			BuildRequestModule.sduiRequestUrl(config)
		end).toThrow("no service base")
	end)
	ItFunction("SHOULD read production's domain from a base URL without a trailing slash", function()
		-- upvalues: BaseUrl (upval), Callback (upval), ExpectFunction (upval), BuildRequestModule (upval)
		BaseUrl = "https://www.roblox.com"
		Callback()
		ExpectFunction(BuildRequestModule.requestUrl("games", "/v1/games")).toBe("https://games.roblox.com/v1/games")
	end)
end)