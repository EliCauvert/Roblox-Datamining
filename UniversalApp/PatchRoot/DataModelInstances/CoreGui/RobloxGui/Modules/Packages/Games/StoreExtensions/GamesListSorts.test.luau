local Games = script:FindFirstAncestor("Games")
local Parent = Games.Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local GamesListSortsModule = require(Games.gamesListSorts)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)

local function _(p1)
	local List = {}
	p1.respond(function(p2)
		-- upvalues: List (copy)
		table.insert(List, p2.url)
		
		return {
			ok = true,
			status = 200,
			body = "{\"sortMetadata\":[{\"sortId\":\"top-trending\",\"sortDisplayName\":\"Top Trending\",\"gameSetTypeId\":100,\"gameSetTargetId\":\"7\"},{\"sortId\":\"top-playing-now\",\"sortDisplayName\":\"Top Playing\",\"gameSetTypeId\":101}]}",
			headers = {}
		}
	end)
	
	return List
end

DescribeFunction("GamesListSorts", function()
	-- upvalues: ItFunction (copy), Callback (copy), GamesListSortsModule (copy), ExpectFunction (copy)
	ItFunction("fetches the ordered sorts from get-sorts-metadata", function()
		-- upvalues: Callback (upval), GamesListSortsModule (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		CallbackResult.set.userId(1)
		local List = {}
		CallbackResult.respond(function(p1)
			-- upvalues: List (copy)
			table.insert(List, p1.url)
			
			return {
				ok = true,
				status = 200,
				body = "{\"sortMetadata\":[{\"sortId\":\"top-trending\",\"sortDisplayName\":\"Top Trending\",\"gameSetTypeId\":100,\"gameSetTargetId\":\"7\"},{\"sortId\":\"top-playing-now\",\"sortDisplayName\":\"Top Playing\",\"gameSetTypeId\":101}]}",
				headers = {}
			}
		end)
		GamesListSortsModule.refresh()
		CallbackResult.advance(2)
		ExpectFunction(#List).toBe(1)
		ExpectFunction(List[1]).toEqual(ExpectFunction.stringContaining("https://apis.roblox.com/charts-api/v1/get-sorts-metadata?sessionId="))
		ExpectFunction(GamesListSortsModule.get().data(false)).toEqual({
			sorts = {
				{
					name = "top-trending",
					displayName = "Top Trending",
					gameSetTypeId = "100",
					gameSetTargetId = "7"
				},
				{
					name = "top-playing-now",
					displayName = "Top Playing",
					gameSetTypeId = "101"
				}
			}
		})
	end)
	ItFunction("refetches only after the expiry, not while fresh or in flight", function()
		-- upvalues: Callback (upval), GamesListSortsModule (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		CallbackResult.set.userId(1)
		local List = {}
		CallbackResult.respond(function(p1)
			-- upvalues: List (copy)
			table.insert(List, p1.url)
			
			return {
				ok = true,
				status = 200,
				body = "{\"sortMetadata\":[{\"sortId\":\"top-trending\",\"sortDisplayName\":\"Top Trending\",\"gameSetTypeId\":100,\"gameSetTargetId\":\"7\"},{\"sortId\":\"top-playing-now\",\"sortDisplayName\":\"Top Playing\",\"gameSetTypeId\":101}]}",
				headers = {}
			}
		end)
		GamesListSortsModule.refresh()
		GamesListSortsModule.refresh()
		CallbackResult.advance(2)
		GamesListSortsModule.refresh()
		CallbackResult.advance(2)
		ExpectFunction(#List).toBe(1)
		CallbackResult.advance(601)
		GamesListSortsModule.refresh()
		CallbackResult.advance(2)
		ExpectFunction(#List).toBe(2)
	end)
end)