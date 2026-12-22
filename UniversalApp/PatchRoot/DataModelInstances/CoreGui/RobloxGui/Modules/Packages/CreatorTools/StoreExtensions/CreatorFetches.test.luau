local CreatorTools = script:FindFirstAncestor("CreatorTools")
local Parent = CreatorTools.Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CreatorEligibilityDataStoreModule = require(CreatorTools.Generated.DataStores.CreatorEligibilityDataStore)
local CreatorGroupsDataStoreModule = require(CreatorTools.Generated.DataStores.CreatorGroupsDataStore)
local PlaceMediaDataStoreModule = require(CreatorTools.Generated.DataStores.PlaceMediaDataStore)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)

local function setup(Body)
	-- upvalues: Callback (copy)
	local CallbackResult = Callback()
	CallbackResult.set.userId(1)
	local List = {}
	CallbackResult.respond(function(p1)
		-- upvalues: List (copy), Body (copy)
		table.insert(List, p1.url)
		
		return { ok = true, status = 200, body = Body, headers = {} }
	end)
	
	return CallbackResult, List
end

DescribeFunction("creator store fetches", function()
	-- upvalues: ItFunction (copy), setup (copy), CreatorGroupsDataStoreModule (copy), ExpectFunction (copy), PlaceMediaDataStoreModule (copy), CreatorEligibilityDataStoreModule (copy)
	ItFunction("requests the groups of a surface", function()
		-- upvalues: setup (upval), CreatorGroupsDataStoreModule (upval), ExpectFunction (upval)
		local GroupsId5NameG, GroupsId5NameG2 = setup("{\"groups\":[{\"id\":5,\"name\":\"G\"}]}")
		local BuildAndFetch = CreatorGroupsDataStoreModule.get().getAndFetch("Build")
		GroupsId5NameG.advance(0)
		ExpectFunction(GroupsId5NameG2).toEqual({
			"https://apis.roblox.com/creator-home-api/v1/groups?surface=Build"
		})
		ExpectFunction(BuildAndFetch.data(false)).toEqual({ groups = { { id = 5, name = "G" } } })
	end)
	ItFunction("requests the media of a place", function()
		-- upvalues: setup (upval), PlaceMediaDataStoreModule (upval), ExpectFunction (upval)
		local DataImageId5AssetTypeId1, DataImageId5AssetTypeId12 = setup("{\"data\":[{\"imageId\":5,\"assetTypeId\":1}]}")
		local _42AndFetch = PlaceMediaDataStoreModule.get().getAndFetch("42")
		DataImageId5AssetTypeId1.advance(0)
		ExpectFunction(DataImageId5AssetTypeId12).toEqual({ "https://develop.roblox.com/v1/places/42/media" })
		ExpectFunction(_42AndFetch.data(false)).toEqual({ data = { { imageId = 5, assetTypeId = 1 } } })
	end)
	ItFunction("requests the eligibility of a user", function()
		-- upvalues: setup (upval), CreatorEligibilityDataStoreModule (upval), ExpectFunction (upval)
		local CountryCodeUS, CountryCodeUS2 = setup("{\"countryCode\":\"US\"}")
		local _7AndFetch = CreatorEligibilityDataStoreModule.get().getAndFetch("7")
		CountryCodeUS.advance(0)
		ExpectFunction(CountryCodeUS2).toEqual({
			"https://apis.roblox.com/core-content/v1/creator-eligibility/7"
		})
		ExpectFunction(_7AndFetch.data(false)).toEqual({ countryCode = "US" })
	end)
end)