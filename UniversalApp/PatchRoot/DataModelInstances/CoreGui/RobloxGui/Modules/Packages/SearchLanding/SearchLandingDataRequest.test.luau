local SearchLanding = script:FindFirstAncestor("SearchLanding")
local Parent = SearchLanding.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AllOnModule = require(Parent.Dev.PlatformFlagsDev.allOn)
local CreateDataRequestSourceModule = require(Parent.SduiPage.createDataRequestSource)
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local AfterEach = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local SearchLandingDefinitionModule = require(SearchLanding.Generated.SearchLandingDefinition)
local SearchLandingPageExtensionsModule = require(SearchLanding.SearchLandingPageExtensions)
local PartyStateStoreModule = require(Parent.Squads.Generated.StateStores.PartyStateStore)
local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(AfterEach)

local function party()
	return {
		squadId = "squad-1",
		initiatorId = 1,
		createdAtTime = "2024-01-01T00:00:00Z",
		updatedAtTime = "2024-01-01T00:00:10Z",
		parentChannelId = "channel-1",
		members = { { userId = 1 } },
		invitees = {}
	}
end

local function mount()
	-- upvalues: Callback (copy), AllOnModule (copy), DefaultHostFlagsModule (copy), CreateDataRequestSourceModule (copy), SearchLandingDefinitionModule (copy), SearchLandingPageExtensionsModule (copy)
	local Sends = {}
	
	Callback({ flags = AllOnModule(DefaultHostFlagsModule()) }).transport.request = function(p1, Callback)
		-- upvalues: Sends (copy)
		table.insert(Sends, {
			url = p1.url,
			complete = function(p2)
				-- upvalues: Callback (copy)
				Callback({
					isOk = true,
					status = 200,
					body = buffer.fromstring(p2),
					headers = {}
				})
			end
		})
		
		return function() end
	end
	
	return {
		sends = Sends,
		source = CreateDataRequestSourceModule(SearchLandingDefinitionModule.sduiPage.dataRequest, SearchLandingDefinitionModule.sduiPage.surfaceKey, SearchLandingPageExtensionsModule, {}, SearchLandingDefinitionModule.requestOptions, function() end, nil)
	}
end

local function _(p1): string
	return `\{"sorts":[\{"contentType":"TrendingSearches","sortId":"{p2}","sortDisplayName":"{p2}","queries":[]}]}`
end

local _ = function(p1): boolean
	return string.find(p1.url, "surface=party", 1, true) ~= nil
end

local function sortIds(Source)
	local ReadResult = Source.read(false)
	local List = {}
	local Sorts = if ReadResult then ReadResult.sorts else {}
	for _, sort in Sorts do
		table.insert(List, sort.sortId)
	end
	return List
end

DescribeFunction("Search landing data request", function()
	-- upvalues: ItFunction (copy), mount (copy), ExpectFunction (copy), sortIds (copy), PartyStateStoreModule (copy), party (copy)
	ItFunction("SHOULD resend into the same slot on a refresh, keeping the shown sorts until the response lands", function()
		-- upvalues: mount (upval), ExpectFunction (upval), sortIds (upval)
		local MountResult = mount()
		MountResult.source.applyWith.begin("mount", nil, false)
		MountResult.sends[1].complete("{\"sorts\":[{\"contentType\":\"TrendingSearches\",\"sortId\":\"first\",\"sortDisplayName\":\"first\",\"queries\":[]}]}")
		ExpectFunction((sortIds(MountResult.source))).toEqual({ "first" })
		MountResult.source.applyWith.begin("refresh", nil, true)
		ExpectFunction(#MountResult.sends).toBe(2)
		ExpectFunction((sortIds(MountResult.source))).toEqual({ "first" })
		MountResult.sends[2].complete("{\"sorts\":[{\"contentType\":\"TrendingSearches\",\"sortId\":\"second\",\"sortDisplayName\":\"second\",\"queries\":[]}]}")
		ExpectFunction((sortIds(MountResult.source))).toEqual({ "second" })
	end)
	ItFunction("SHOULD refetch with the party surface into the same slot when a squad is joined, never empty in between", function()
		-- upvalues: mount (upval), ExpectFunction (upval), PartyStateStoreModule (upval), party (upval), sortIds (upval)
		local MountResult = mount()
		MountResult.source.applyWith.begin("mount", nil, false)
		MountResult.sends[1].complete("{\"sorts\":[{\"contentType\":\"TrendingSearches\",\"sortId\":\"solo\",\"sortDisplayName\":\"solo\",\"queries\":[]}]}")
		ExpectFunction(string.find(MountResult.sends[1].url, "surface=party", 1, true) ~= nil).toBe(false)
		PartyStateStoreModule.get().applyParty((party()))
		MountResult.source.applyWith.begin("refresh", nil, true)
		ExpectFunction(string.find(MountResult.sends[2].url, "surface=party", 1, true) ~= nil).toBe(true)
		ExpectFunction((sortIds(MountResult.source))).toEqual({ "solo" })
		MountResult.sends[2].complete("{\"sorts\":[{\"contentType\":\"TrendingSearches\",\"sortId\":\"party\",\"sortDisplayName\":\"party\",\"queries\":[]}]}")
		ExpectFunction((sortIds(MountResult.source))).toEqual({ "party" })
		ExpectFunction(#MountResult.sends).toBe(2)
	end)
end)