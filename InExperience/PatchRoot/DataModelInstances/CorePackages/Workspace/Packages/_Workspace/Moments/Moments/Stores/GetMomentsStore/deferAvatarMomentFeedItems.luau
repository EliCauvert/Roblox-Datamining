-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.6ms ]]

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local SignalsModule = require(Parent.Signals)
local MomentsCommonModule = require(Parent.MomentsCommon)
local _ = require(Parent.DataHydration.MomentsStoreTypes)
local _ = require(Moments.Components.Feed.FeedTypes)
local AvatarMomentPostHydrationModule = require(script.Parent.AvatarMomentPostHydration)
local Analytics = MomentsCommonModule.Analytics
local GetAvatarPostPayloadFunction = AvatarMomentPostHydrationModule.getAvatarPostPayload
local ClassifyPostFunction = AvatarMomentPostHydrationModule.classifyPost

local function hydrateAvatarMomentFeedItemFromPost(p1, DataResult, PostAssetId)
	-- upvalues: GetAvatarPostPayloadFunction (copy), ClassifyPostFunction (copy), Analytics (copy)
	local Stage = "extractAvatarPostPayload"
	local Success, Result = pcall(function()
		-- upvalues: GetAvatarPostPayloadFunction (upval), DataResult (copy), Stage (ref), ClassifyPostFunction (upval), p1 (copy)
		local AvatarPostPayload, AvatarPostPayload2 = GetAvatarPostPayloadFunction(DataResult)
		
		if AvatarPostPayload == nil then
			Stage = "findInlineScene"
			
			return nil
		elseif AvatarPostPayload2 == nil then
			Stage = "findOutfitAnnotation"
			
			return nil
		else
			Stage = "classifyAvatarPost"
			
			return ClassifyPostFunction(p1, DataResult, AvatarPostPayload, AvatarPostPayload2)
		end
	end)
	
	if Success and Result ~= nil then
		return Result
	else
		Analytics.fireAnalyticsEvent(Analytics.EventNames.AvatarMomentLoadFailed, {
			stage = Stage,
			momentId = p1.moment.momentId,
			feedItemId = p1.moment.recommendationMetadata.feedItemId,
			postAssetId = tostring(PostAssetId)
		})
		
		return nil
	end
end

return function(AvatarMomentInfos, p1)
	-- upvalues: Analytics (copy), SignalsModule (copy), hydrateAvatarMomentFeedItemFromPost (copy)
	for i, AvatarMomentInfo in AvatarMomentInfos do
		if AvatarMomentInfo.kind == "moment" then
			local PostAsset = AvatarMomentInfo.moment.postAsset
			
			if PostAsset ~= nil and PostAsset.isAvatar == true then
				local PostAssetId: number = PostAsset.postAssetId
				
				if typeof(PostAssetId) ~= "number" or PostAssetId <= 0 then
					Analytics.fireAnalyticsEvent(Analytics.EventNames.AvatarMomentLoadFailed, {
						stage = "validatePostAssetId",
						momentId = AvatarMomentInfo.moment.momentId,
						feedItemId = AvatarMomentInfo.moment.recommendationMetadata.feedItemId
					})
				else
					local Config = { item = nil }
					local v1 = nil
					local Data = Config
					local CachedPostAsset = p1.getCachedPostAsset(PostAssetId)
					local Signal, Signal2 = SignalsModule.createSignal(false)
					local Flag = false
					
					local function reportLoadFailure()
						-- upvalues: Flag (ref), Analytics (upval), AvatarMomentInfo (copy), PostAssetId (copy)
						if not Flag then
							Flag = true
							Analytics.fireAnalyticsEvent(Analytics.EventNames.AvatarMomentLoadFailed, {
								stage = "loadPostAsset",
								momentId = AvatarMomentInfo.moment.momentId,
								feedItemId = AvatarMomentInfo.moment.recommendationMetadata.feedItemId,
								postAssetId = tostring(PostAssetId)
							})
						end
					end
					
					AvatarMomentInfos[i] = {
						kind = "avatarMoment",
						moment = AvatarMomentInfo.moment,
						deferred = {
							startLoading = function()
								-- upvalues: Signal (copy), p1 (copy), PostAssetId (copy), Signal2 (copy)
								if not Signal(false) then
									p1.getAndFetchPostAsset(PostAssetId)
									Signal2(true)
								end
							end,
							getLoadResult = SignalsModule.createComputed(function(p2)
								-- upvalues: Signal (copy), CachedPostAsset (copy), reportLoadFailure (copy), Config (copy), v1 (ref), Data (ref), hydrateAvatarMomentFeedItemFromPost (upval), AvatarMomentInfo (copy), PostAssetId (copy)
								if not Signal(p2) then
									return nil
								end
								if CachedPostAsset.status(p2) == "NotReady" then
									return nil
								end
								local DataResult = CachedPostAsset.data(p2)
								
								if DataResult == nil then
									reportLoadFailure()
									
									return Config
								end
								if DataResult ~= v1 then
									v1 = DataResult
									Data = {
										item = hydrateAvatarMomentFeedItemFromPost(AvatarMomentInfo, DataResult, PostAssetId)
									}
								end
								return Data
							end)
						}
					}
				end
			end
		end
	end
end