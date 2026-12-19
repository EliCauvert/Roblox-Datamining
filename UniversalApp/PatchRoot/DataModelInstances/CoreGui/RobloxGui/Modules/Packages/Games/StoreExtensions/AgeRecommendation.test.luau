local Games = script:FindFirstAncestor("Games")
local Parent = Games.Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AgeRecommendationDataStoreModule = require(Games.Generated.DataStores.AgeRecommendationDataStore)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)
DescribeFunction("AgeRecommendation fetch", function()
	-- upvalues: ItFunction (copy), Callback (copy), AgeRecommendationDataStoreModule (copy), ExpectFunction (copy)
	ItFunction("posts the universe id and keeps the displayed fields and the content maturity", function()
		-- upvalues: Callback (upval), AgeRecommendationDataStoreModule (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		CallbackResult.set.userId(1)
		local List = {}
		CallbackResult.respond(function(p1)
			-- upvalues: List (copy)
			table.insert(List, p1)
			
			return {
				ok = true,
				status = 200,
				body = "{\"ageRecommendationDetails\":{\"summary\":{\"ageRecommendation\":{\"displayName\":\"Ages 9+\",\"igrsRating\":\"9\",\"minimumAgeDisplay\":\"9+\",\"contentMaturity\":\"mild\",\"unused\":1}}}}",
				headers = {}
			}
		end)
		local _42AndFetch = AgeRecommendationDataStoreModule.get().getAndFetch("42")
		CallbackResult.advance(1)
		ExpectFunction(List[1].url).toBe("https://apis.roblox.com/experience-guidelines-api/experience-guidelines/get-age-recommendation")
		ExpectFunction(List[1].method).toBe("POST")
		ExpectFunction(_42AndFetch.data(false)).toEqual({
			displayName = "Ages 9+",
			igrsRating = "9",
			minimumAgeDisplay = "9+",
			contentMaturity = "mild"
		})
	end)
	ItFunction("replaces a hydrated record on a fetch, dropping a field the response omits", function()
		-- upvalues: Callback (upval), AgeRecommendationDataStoreModule (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		CallbackResult.set.userId(1)
		CallbackResult.respond(function(_)
			return {
				ok = true,
				status = 200,
				body = "{\"ageRecommendationDetails\":{\"summary\":{\"ageRecommendation\":{\"displayName\":\"Ages 9+\"}}}}",
				headers = {}
			}
		end)
		local GetResult = AgeRecommendationDataStoreModule.get()
		GetResult.updateMany({
			["42"] = { displayName = "Old", contentMaturity = "mature" }
		}, false)
		local _42AndFetch = GetResult.getAndFetch("42")
		CallbackResult.advance(1)
		ExpectFunction(_42AndFetch.data(false)).toEqual({ displayName = "Ages 9+" })
	end)
	ItFunction("caches an empty record when the response has no age recommendation", function()
		-- upvalues: Callback (upval), AgeRecommendationDataStoreModule (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		CallbackResult.set.userId(1)
		CallbackResult.respond(function(_)
			return {
				ok = true,
				status = 200,
				body = "{\"ageRecommendationDetails\":{\"summary\":{}}}",
				headers = {}
			}
		end)
		local _42AndFetch = AgeRecommendationDataStoreModule.get().getAndFetch("42")
		CallbackResult.advance(1)
		ExpectFunction(_42AndFetch.data(false)).toEqual({})
	end)
end)