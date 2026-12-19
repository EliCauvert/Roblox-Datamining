local PlaceDetails = script:FindFirstAncestor("PlaceDetails")
local Parent = PlaceDetails.Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local PlaceDetailsDataStoreModule = require(PlaceDetails.Generated.DataStores.PlaceDetailsDataStore)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)
DescribeFunction("PlaceDetails", function()
	-- upvalues: ItFunction (copy), Callback (copy), PlaceDetailsDataStoreModule (copy), ExpectFunction (copy)
	ItFunction("fetches the ids in one batch and stores the universe id as a string", function()
		-- upvalues: Callback (upval), PlaceDetailsDataStoreModule (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		CallbackResult.set.userId(1)
		local List = {}
		CallbackResult.respond(function(p1)
			-- upvalues: List (copy)
			table.insert(List, p1.url)
			
			return {
				ok = true,
				status = 200,
				body = "[{\"placeId\":10,\"name\":\"A\",\"universeId\":100},{\"placeId\":20,\"name\":\"B\"}]",
				headers = {}
			}
		end)
		local GetResult = PlaceDetailsDataStoreModule.get()
		local _10AndFetch = GetResult.getAndFetch("10")
		local _20AndFetch = GetResult.getAndFetch("20")
		CallbackResult.advance(1)
		ExpectFunction(#List).toBe(1)
		ExpectFunction((string.sub(List[1], 1, 66))).toBe("https://games.roblox.com/v1/games/multiget-place-details?placeIds=")
		ExpectFunction(#string.split(List[1], "&placeIds=")).toBe(2)
		ExpectFunction(_10AndFetch.data(false)).toEqual({ name = "A", universeId = "100" })
		ExpectFunction(_20AndFetch.data(false)).toEqual({ name = "B" })
	end)
	ItFunction("replaces a cached record on replaceMany, so a nil universe id clears the cached one", function()
		-- upvalues: Callback (upval), PlaceDetailsDataStoreModule (upval), ExpectFunction (upval)
		Callback()
		local GetResult = PlaceDetailsDataStoreModule.get()
		GetResult.update("10", { name = "A", universeId = "100" })
		GetResult.replaceMany({ ["10"] = { name = "A" } })
		ExpectFunction(GetResult.get("10").data(false)).toEqual({ name = "A" })
	end)
end)