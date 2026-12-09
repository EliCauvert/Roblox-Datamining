local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local SignalsModule = require(Parent.Signals)
local _ = require(Parent.DataHydration.MomentsStoreTypes)
local _ = require(Moments.Components.Feed.FeedTypes)
local AvatarMomentPostHydrationModule = require(script.Parent.AvatarMomentPostHydration)
local Analytics = require(Parent.MomentsCommon).Analytics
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

return function(List, p1)
	-- upvalues: Analytics (copy), SignalsModule (copy), hydrateAvatarMomentFeedItemFromPost (copy)
	for i, value in List do
		if value.kind == "moment" then
			local PostAsset = value.moment.postAsset
			
			if PostAsset ~= nil and PostAsset.isAvatar == true then
				local PostAssetId: number = PostAsset.postAssetId
				
				if typeof(PostAssetId) == "number" and PostAssetId > 0 then
					local config = { item = nil }
					local v1 = nil
					local Config = config
					local CachedPostAsset = p1.getCachedPostAsset(PostAssetId)
					local Signal, Signal2 = SignalsModule.createSignal(false)
					local Flag = false
					
					local function reportLoadFailure()
						-- upvalues: Flag (ref), Analytics (upval), value (copy), PostAssetId (copy)
						if not Flag then
							Flag = true
							Analytics.fireAnalyticsEvent(Analytics.EventNames.AvatarMomentLoadFailed, {
								stage = "loadPostAsset",
								momentId = value.moment.momentId,
								feedItemId = value.moment.recommendationMetadata.feedItemId,
								postAssetId = tostring(PostAssetId)
							})
							
							return
						end
					end
					
					List[i] = {
						kind = "avatarMoment",
						moment = value.moment,
						deferred = {
							startLoading = function()
								-- upvalues: Signal (copy), p1 (copy), PostAssetId (copy), Signal2 (copy)
								if not Signal(false) then
									p1.getAndFetchPostAsset(PostAssetId)
									Signal2(true)
									
									return
								end
							end,
							getLoadResult = SignalsModule.createComputed(function(p2)
								-- upvalues: Signal (copy), CachedPostAsset (copy), reportLoadFailure (copy), config (copy), v1 (ref), Config (ref), hydrateAvatarMomentFeedItemFromPost (upval), value (copy), PostAssetId (copy)
								if not Signal(p2) then
									return nil
								end
								if CachedPostAsset.status(p2) == "NotReady" then
									return nil
								end
								local DataResult = CachedPostAsset.data(p2)
								
								if DataResult == nil then
									reportLoadFailure()
									
									return config
								end
								if DataResult ~= v1 then
									v1 = DataResult
									Config = {
										item = hydrateAvatarMomentFeedItemFromPost(value, DataResult, PostAssetId)
									}
								end
								return Config
							end)
						}
					}
				else
					Analytics.fireAnalyticsEvent(Analytics.EventNames.AvatarMomentLoadFailed, {
						stage = "validatePostAssetId",
						momentId = value.moment.momentId,
						feedItemId = value.moment.recommendationMetadata.feedItemId
					})
				end
			end
		end
	end
end