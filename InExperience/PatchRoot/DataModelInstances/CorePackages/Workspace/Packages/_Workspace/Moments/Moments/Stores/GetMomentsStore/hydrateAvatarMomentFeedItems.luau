-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.5ms ]]

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local _ = require(Parent.DataHydration.MomentsStoreTypes)
local MomentsCommonModule = require(Parent.MomentsCommon)
local FFlagMomentsRenderAvatarPostsInFeed = require(Parent.SharedFlags).FFlagMomentsRenderAvatarPostsInFeed
local _ = require(Moments.Components.Feed.FeedTypes)
local AvatarMomentPostHydrationModule = require(script.Parent.AvatarMomentPostHydration)
local Analytics = MomentsCommonModule.Analytics
local GetAvatarPostPayloadFunction = AvatarMomentPostHydrationModule.getAvatarPostPayload
local ClassifyPostFunction = AvatarMomentPostHydrationModule.classifyPost

local function hydrateAvatarMomentFeedItemsImpl(Tbl, p1)
	-- upvalues: Analytics (copy), GetAvatarPostPayloadFunction (copy), ClassifyPostFunction (copy)
	local Copy = table.clone(Tbl)
	local T = {}
	
	for i, Item in Tbl do
		if Item.kind == "moment" then
			local PostAsset = Item.moment.postAsset
			
			if PostAsset ~= nil and PostAsset.isAvatar == true then
				local PostAssetId: number = PostAsset.postAssetId
				
				if typeof(PostAssetId) ~= "number" or PostAssetId <= 0 then
					Analytics.fireAnalyticsEvent(Analytics.EventNames.AvatarMomentLoadFailed, {
						stage = "validatePostAssetId",
						momentId = Item.moment.momentId,
						feedItemId = Item.moment.recommendationMetadata.feedItemId
					})
				else
					Copy[i] = nil
					local Success, Result = pcall(p1.getAndFetchPostAsset, PostAssetId)
					
					if Success then
						T[i] = { item = Item, postAssetId = PostAssetId, result = Result }
					else
						Analytics.fireAnalyticsEvent(Analytics.EventNames.AvatarMomentLoadFailed, {
							stage = "fetchPostAsset",
							momentId = Item.moment.momentId,
							feedItemId = Item.moment.recommendationMetadata.feedItemId,
							postAssetId = tostring(PostAssetId)
						})
					end
				end
			end
		end
	end
	for i, Value in T do
		local Item = Value.item
		local PostAssetId = Value.postAssetId
		local Result1 = Value.result
		local Stage = "loadPostAsset"
		local Success1, Result2 = pcall(function()
			-- upvalues: Result1 (copy), Stage (ref), GetAvatarPostPayloadFunction (upval), ClassifyPostFunction (upval), Item (copy)
			local StatusResult = Result1.status(false)
			while StatusResult == "NotReady" do
				task.wait()
				StatusResult = Result1.status(false)
			end
			local DataResult = Result1.data(false)
			
			if DataResult == nil then
				return nil
			end
			Stage = "extractAvatarPostPayload"
			local AvatarPostPayload, AvatarPostPayload2 = GetAvatarPostPayloadFunction(DataResult)
			
			if AvatarPostPayload == nil then
				Stage = "findInlineScene"
				
				return nil
			elseif AvatarPostPayload2 == nil then
				Stage = "findOutfitAnnotation"
				
				return nil
			else
				Stage = "classifyAvatarPost"
				
				return ClassifyPostFunction(Item, DataResult, AvatarPostPayload, AvatarPostPayload2)
			end
		end)
		
		if Success1 and Result2 ~= nil then
			Copy[i] = Result2
		else
			Analytics.fireAnalyticsEvent(Analytics.EventNames.AvatarMomentLoadFailed, {
				stage = Stage,
				momentId = Item.moment.momentId,
				feedItemId = Item.moment.recommendationMetadata.feedItemId,
				postAssetId = tostring(PostAssetId)
			})
		end
	end
	local List = {}
	
	for i = 1, #Tbl do
		local Entry = Copy[i]
		
		if Entry ~= nil then
			table.insert(List, Entry)
		end
	end
	return List
end

return function(p2, p3)
	-- upvalues: FFlagMomentsRenderAvatarPostsInFeed (copy), hydrateAvatarMomentFeedItemsImpl (copy)
	return if FFlagMomentsRenderAvatarPostsInFeed then hydrateAvatarMomentFeedItemsImpl(p2, p3) else p2
end