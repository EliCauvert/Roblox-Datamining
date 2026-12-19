local FriendRecommendations = script:FindFirstAncestor("FriendRecommendations")
local Parent = FriendRecommendations.Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local FriendRecommendationsDataStoreModule = require(FriendRecommendations.Generated.DataStores.FriendRecommendationsDataStore)
local RecommendationTypeModule = require(FriendRecommendations.RecommendationType)
local AfterEachFunction = JestGlobalsModule.afterEach
local BeforeEachFunction = JestGlobalsModule.beforeEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)

local function _()
	-- upvalues: Callback (copy), FriendRecommendationsDataStoreModule (copy)
	local CallbackResult = Callback()
	CallbackResult.set.userId(1)
	
	return FriendRecommendationsDataStoreModule.create(CallbackResult)
end

DescribeFunction("FriendRecommendations", function()
	-- upvalues: BeforeEachFunction (copy), Callback (copy), FriendRecommendationsDataStoreModule (copy), AfterEachFunction (copy), ItFunction (copy), RecommendationTypeModule (copy), ExpectFunction (copy)
	local CreateResult = nil
	BeforeEachFunction(function()
		-- upvalues: CreateResult (ref), Callback (upval), FriendRecommendationsDataStoreModule (upval)
		local CallbackResult = Callback()
		CallbackResult.set.userId(1)
		CreateResult = FriendRecommendationsDataStoreModule.create(CallbackResult)
	end)
	AfterEachFunction(function()
		-- upvalues: CreateResult (ref)
		CreateResult.dispose()
	end)
	ItFunction("reads a replaced recommendation by id", function()
		-- upvalues: CreateResult (ref), RecommendationTypeModule (upval), ExpectFunction (upval)
		CreateResult.replaceFriendRecommendations({
			["123"] = {
				contextType = "Frequents",
				mutualFriendsCount = 4,
				recommendationType = RecommendationTypeModule.User
			}
		})
		ExpectFunction(CreateResult.getFriendRecommendation("123").data(false)).toEqual({
			contextType = "Frequents",
			mutualFriendsCount = 4,
			recommendationType = RecommendationTypeModule.User
		})
	end)
	ItFunction("hides ids the next replace omits, for retained readers too", function()
		-- upvalues: CreateResult (ref), RecommendationTypeModule (upval), ExpectFunction (upval)
		CreateResult.replaceFriendRecommendations({
			["contact-1"] = {
				contactName = "Contact Name",
				recommendationType = RecommendationTypeModule.Contact
			}
		})
		local Contact1FriendRecommendation = CreateResult.getFriendRecommendation("contact-1")
		CreateResult.replaceFriendRecommendations({})
		ExpectFunction(Contact1FriendRecommendation.data(false)).toBeNil()
		ExpectFunction(CreateResult.getFriendRecommendation("contact-1").data(false)).toBeNil()
	end)
	ItFunction("keeps recommendations per store", function()
		-- upvalues: Callback (upval), FriendRecommendationsDataStoreModule (upval), CreateResult (ref), RecommendationTypeModule (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		CallbackResult.set.userId(1)
		local NewFriendRecommendationsDataStore = FriendRecommendationsDataStoreModule.create(CallbackResult)
		CreateResult.replaceFriendRecommendations({
			["123"] = { recommendationType = RecommendationTypeModule.User }
		})
		ExpectFunction(CreateResult.getFriendRecommendation("123").data(false)).toEqual({ recommendationType = RecommendationTypeModule.User })
		ExpectFunction(NewFriendRecommendationsDataStore.getFriendRecommendation("123").data(false)).toBeNil()
		NewFriendRecommendationsDataStore.dispose()
	end)
end)