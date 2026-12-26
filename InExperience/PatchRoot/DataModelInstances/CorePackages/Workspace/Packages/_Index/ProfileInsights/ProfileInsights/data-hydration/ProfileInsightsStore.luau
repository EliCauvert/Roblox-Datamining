-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.6ms ]]

local Parent = script:FindFirstAncestor("ProfileInsights").Parent
local SignalsModule = require(Parent.Signals)
local CreateSignalFunction = SignalsModule.createSignal
local CreateComputedFunction = SignalsModule.createComputed
local ProfileInsightsModelModule = require(script.Parent.ProfileInsightsModel)
local HttpService = game:GetService("HttpService")
local ProfileInsightsStoreHttpTimeout = game:DefineFastInt("ProfileInsightsStoreHttpTimeout", 1500)
local FFlagAddFriendsPageTrustedFriendRequestSection = require(Parent.SharedFlags).FFlagAddFriendsPageTrustedFriendRequestSection
local FFlagUserSearchClassmatesInsight = require(Parent.SharedFlags).FFlagUserSearchClassmatesInsight
local UrlBuilderModule = require(Parent.UrlBuilder)
local Url = UrlBuilderModule.UrlBuilder.new({
	path = "profile-insights-api/v1/multiProfileInsights",
	base = UrlBuilderModule.UrlBase.APIS
})()

local function makeHttpCall(UserIds, Count, RankingStrategy, Callback)
	-- upvalues: HttpService (copy), Url (copy), FFlagUserSearchClassmatesInsight (copy), ProfileInsightsStoreHttpTimeout (copy)
	HttpService:RequestInternal({
		Method = "POST",
		Priority = 0,
		Url = Url,
		Body = HttpService:JSONEncode({
			userIds = UserIds,
			count = if FFlagUserSearchClassmatesInsight and Count then Count elseif RankingStrategy then nil else Count or 2,
			rankingStrategy = RankingStrategy
		}),
		Timeout = ProfileInsightsStoreHttpTimeout,
		CachePolicy = Enum.HttpCachePolicy.None,
		Headers = {
			["Content-Type"] = "application/json",
			Accept = "application/json"
		},
		RequestType = Enum.HttpRequestType.Default
	}):Start(function(p1, p2)
		-- upvalues: HttpService (upval), Callback (copy)
		local v1 = nil
		local Enabled = false
		
		if p2 and p2.Body then
			Enabled, v11 = pcall(function()
				-- upvalues: HttpService (upval), p2 (copy)
				return HttpService:JSONDecode(p2.Body)
			end)
		end
		Callback(if p1 then Enabled else false, v1)
	end)
end

local function createFetchResult(Status, Data)
	return { status = Status, data = Data }
end

return CreateComputedFunction(function(_)
	-- upvalues: ProfileInsightsModelModule (copy), CreateSignalFunction (copy), FFlagAddFriendsPageTrustedFriendRequestSection (copy), makeHttpCall (copy), HttpService (copy)
	local ProfileInsightsSignalLists = {}
	local ProfileInsightsSignalLists1 = {}
	local ProfileInsightsSignalList = ProfileInsightsModelModule.createProfileInsightsSignalList()
	
	local function getCacheKey(List, Count, RankingStrategy): string --[[ Line: 109 | Recovered 2 calls inlined by the compiler ]]
		return table.concat(List, ",") .. tostring(Count) .. tostring(RankingStrategy)
	end
	
	local function mergeWithExisting(PageId, ProfileInsights)
		-- upvalues: ProfileInsightsSignalLists1 (copy)
		local ProfileInsightsSignalList = ProfileInsightsSignalLists1[PageId]
		
		if not ProfileInsightsSignalList then
			return ProfileInsights
		end
		local T = {}
		local List = {
			table.unpack(ProfileInsightsSignalList.getProfileInsights(false))
		}
		local Flag = false
		
		for _, Value in List do
			T[Value.targetUserId] = true
		end
		for _, ProfileInsight in ProfileInsights do
			if not T[ProfileInsight.targetUserId] then
				T[ProfileInsight.targetUserId] = true
				table.insert(List, ProfileInsight)
				Flag = true
			end
		end
		return if Flag then List else ProfileInsightsSignalList.getProfileInsights(false)
	end
	
	return {
		getProfileInsightsByUserId = function(p1)
			-- upvalues: CreateSignalFunction (upval), FFlagAddFriendsPageTrustedFriendRequestSection (upval), ProfileInsightsSignalLists (copy), ProfileInsightsSignalList (copy), ProfileInsightsModelModule (upval), makeHttpCall (upval), getCacheKey (copy)
			local UserIds = p1.userIds
			local Count = p1.count
			local RankingStrategy = p1.rankingStrategy
			
			if not UserIds or #UserIds == 0 then
				return CreateSignalFunction({ status = "success", data = {} })
			end
			local CacheKey: string = getCacheKey(UserIds, Count, RankingStrategy)
			
			if FFlagAddFriendsPageTrustedFriendRequestSection and p1.skipFetch and not ProfileInsightsSignalLists[CacheKey] then
				return CreateSignalFunction({ status = "success", data = ProfileInsightsSignalList })
			end
			if ProfileInsightsSignalLists[CacheKey] and not p1.forceFetch then
				return CreateSignalFunction({
					status = "success",
					data = ProfileInsightsSignalLists[CacheKey]
				})
			end
			if not ProfileInsightsSignalLists[CacheKey] then
				ProfileInsightsSignalLists[CacheKey] = ProfileInsightsModelModule.createProfileInsightsSignalList()
			end
			if FFlagAddFriendsPageTrustedFriendRequestSection and p1.skipFetch then
				return CreateSignalFunction({
					status = "success",
					data = ProfileInsightsSignalLists[CacheKey]
				})
			else
				local Signal, Signal2 = CreateSignalFunction({
					status = "fetching",
					data = ProfileInsightsSignalLists[CacheKey]
				})
				makeHttpCall(UserIds, Count, RankingStrategy, function(p2, p3)
					-- upvalues: ProfileInsightsSignalLists (upval), CacheKey (copy), ProfileInsightsModelModule (upval), Signal2 (copy)
					if p2 and p3.userInsights then
						ProfileInsightsSignalLists[CacheKey].setProfileInsights(ProfileInsightsModelModule.createProfileInsightsList(p3.userInsights))
						Signal2({
							status = "success",
							data = ProfileInsightsSignalLists[CacheKey]
						})
					else
						Signal2({
							status = "failed",
							data = ProfileInsightsSignalLists[CacheKey]
						})
					end
				end)
				
				return Signal
			end
		end,
		getProfileInsightsByPage = function(p1)
			-- upvalues: HttpService (upval), ProfileInsightsSignalLists1 (copy), ProfileInsightsModelModule (upval), CreateSignalFunction (upval), ProfileInsightsSignalLists (copy), mergeWithExisting (copy), makeHttpCall (upval), getCacheKey (copy)
			local PageId = if p1.pageId then p1.pageId else HttpService:GenerateGUID(false)
			local UserIds = p1.userIds
			local Count = p1.count
			local RankingStrategy = p1.rankingStrategy
			
			if not ProfileInsightsSignalLists1[PageId] then
				ProfileInsightsSignalLists1[PageId] = ProfileInsightsModelModule.createProfileInsightsSignalList()
			end
			if not UserIds or #UserIds == 0 then
				return CreateSignalFunction({
					status = "success",
					data = ProfileInsightsSignalLists1[PageId]
				})
			end
			local CacheKey: string = getCacheKey(UserIds, Count, RankingStrategy)
			
			if ProfileInsightsSignalLists[CacheKey] then
				ProfileInsightsSignalLists1[PageId].setProfileInsights((mergeWithExisting(PageId, ProfileInsightsSignalLists[CacheKey].getProfileInsights(false))))
				
				return CreateSignalFunction({
					status = "success",
					data = ProfileInsightsSignalLists1[PageId]
				})
			else
				ProfileInsightsSignalLists[CacheKey] = ProfileInsightsModelModule.createProfileInsightsSignalList()
				local Signal, Signal2 = CreateSignalFunction({
					status = "success",
					data = ProfileInsightsSignalLists1[PageId]
				})
				makeHttpCall(UserIds, Count, RankingStrategy, function(p2, p3)
					-- upvalues: ProfileInsightsModelModule (upval), ProfileInsightsSignalLists (upval), CacheKey (copy), ProfileInsightsSignalLists1 (upval), PageId (copy), mergeWithExisting (upval), Signal2 (copy)
					if p2 and p3.userInsights then
						local ProfileInsightsList = ProfileInsightsModelModule.createProfileInsightsList(p3.userInsights)
						ProfileInsightsSignalLists[CacheKey].setProfileInsights(ProfileInsightsList)
						ProfileInsightsSignalLists1[PageId].setProfileInsights((mergeWithExisting(PageId, ProfileInsightsList)))
						Signal2({
							status = "success",
							data = ProfileInsightsSignalLists1[PageId]
						})
					else
						Signal2({ status = "failed", data = {} })
					end
				end)
				
				return Signal
			end
		end
	}
end)