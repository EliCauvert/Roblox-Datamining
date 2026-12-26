-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.4ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local DataHydrationModule = require(Parent.DataHydration)
local MomentsTypesModule = require(Parent.MomentsTypes)
local _ = require(Parent.DataHydration.MomentsStoreTypes)
local MomentsGetMomentsStoreModule = require(Parent.DataHydration.MomentsGetMomentsStore)
local FFlagAppChatMomentShareCardEdgeCasesModule = require(AppChat.Flags.FFlagAppChatMomentShareCardEdgeCases)
local NewResult = require(AppChat.Logger):new(script.Name)
local MomentStatus = MomentsTypesModule.Enums.MomentStatus
local ShareLinkTargetIdType = MomentsTypesModule.Enums.ShareLinkTargetIdType

return function(p1)
	-- upvalues: DataHydrationModule (copy), NewResult (copy), MomentsGetMomentsStoreModule (copy), MomentStatus (copy), FFlagAppChatMomentShareCardEdgeCasesModule (copy), ShareLinkTargetIdType (copy)
	local p2 = p1 or {}
	
	local function createResolver(FeedItemId)
		-- upvalues: DataHydrationModule (upval), p2 (copy), NewResult (upval), MomentsGetMomentsStoreModule (upval), MomentStatus (upval), FFlagAppChatMomentShareCardEdgeCasesModule (upval), ShareLinkTargetIdType (upval)
		return DataHydrationModule.createDataResolver({
			supportsMultiGet = true,
			queueProcessDelaySec = 0,
			replaceItems = true,
			cache = DataHydrationModule.createDataCache(p2.ttlSeconds, p2.failedTtlSeconds),
			logError = function(p3)
				-- upvalues: NewResult (upval)
				NewResult:warning(`Error resolving Moment details: {tostring(p3)}`)
			end,
			fetchFn = function(List)
				-- upvalues: MomentsGetMomentsStoreModule (upval), FeedItemId (copy), MomentStatus (upval), FFlagAppChatMomentShareCardEdgeCasesModule (upval), ShareLinkTargetIdType (upval)
				local List1 = {}
				
				for i in List do
					table.insert(List1, i)
				end
				return MomentsGetMomentsStoreModule(false).getMomentsByIds(List1, FeedItemId):andThen(function(Result)
					-- upvalues: MomentStatus (upval), FFlagAppChatMomentShareCardEdgeCasesModule (upval), FeedItemId (upval), ShareLinkTargetIdType (upval), List (copy)
					local T = {}
					
					for _, Moment in Result.moments do
						local IsNotStatusMatch: boolean = Moment.isModerated ~= true and Moment.status ~= MomentStatus.Deleted
						
						if FFlagAppChatMomentShareCardEdgeCasesModule or IsNotStatusMatch then
							local FeedItemId1 = if FeedItemId == ShareLinkTargetIdType.FeedItemId then Moment.recommendationMetadata.feedItemId else Moment.momentId
							
							if FeedItemId1 ~= nil and List[FeedItemId1] ~= nil then
								T[FeedItemId1] = Moment
							end
						end
					end
					return T
				end)
			end
		})
	end
	
	local Resolver = createResolver(nil)
	local Resolver1 = createResolver(ShareLinkTargetIdType.FeedItemId)
	
	local function getResolver(FeedItemId) --[[ Line: 78 | Recovered 3 calls inlined by the compiler ]]
		-- upvalues: ShareLinkTargetIdType (upval), Resolver1 (copy), Resolver (copy)
		return if FeedItemId == ShareLinkTargetIdType.FeedItemId then Resolver1 else Resolver
	end
	
	return {
		getCachedMomentDetails = function(p3, p4)
			-- upvalues: ShareLinkTargetIdType (upval), Resolver1 (copy), Resolver (copy), getResolver (copy)
			return getResolver(p4).getCachedItem(p3)
		end,
		fetchMomentDetails = function(p3, p4)
			-- upvalues: ShareLinkTargetIdType (upval), Resolver1 (copy), Resolver (copy), getResolver (copy)
			return getResolver(p4).fetchItem(p3)
		end,
		getAndFetchMomentDetails = function(p3, p4)
			-- upvalues: ShareLinkTargetIdType (upval), Resolver1 (copy), Resolver (copy), getResolver (copy)
			return getResolver(p4).getAndFetchItem(p3)
		end,
		clear = function()
			-- upvalues: Resolver (copy), Resolver1 (copy)
			Resolver.clear()
			Resolver1.clear()
		end,
		dispose = function()
			-- upvalues: Resolver (copy), Resolver1 (copy)
			Resolver.dispose()
			Resolver1.dispose()
		end
	}
end