local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local _ = require(Parent.Signals)
local _ = require(Parent.MomentsCommon)
local _ = require(Moments.Components.Feed.FeedTypes)
local FFlagMomentsRenderAvatarPostsInFeed = require(Parent.SharedFlags).FFlagMomentsRenderAvatarPostsInFeed
local GameGetPlayabilityStoreModule = require(Parent.DataHydration.GameGetPlayabilityStore)
local IsVideoEligibleForPlayabilityFunction = require(Parent.VideoUtils).isVideoEligibleForPlayability
local ToMediaItemModule = require(script.Parent.toMediaItem)

local function _(p1): boolean
	-- upvalues: FFlagMomentsRenderAvatarPostsInFeed (copy)
	if FFlagMomentsRenderAvatarPostsInFeed and p1.kind == "avatarMoment" then
		return p1.moment.metadata ~= nil
	elseif p1.kind == "moment" then
		local Moment = p1.moment
		
		return Moment ~= nil and Moment.metadata ~= nil
	else
		return false
	end
end

return function(p1, GetPlaybackActive, GetCanAutoPlay)
	-- upvalues: FFlagMomentsRenderAvatarPostsInFeed (copy), GameGetPlayabilityStoreModule (copy), IsVideoEligibleForPlayabilityFunction (copy), ToMediaItemModule (copy)
	local Playabilities = {}
	
	local function v11(p2, p3)
		-- upvalues: FFlagMomentsRenderAvatarPostsInFeed (upval), Playabilities (copy), GameGetPlayabilityStoreModule (upval), IsVideoEligibleForPlayabilityFunction (upval)
		local HasMetadata = nil
		if FFlagMomentsRenderAvatarPostsInFeed and p2.kind == "avatarMoment" then
			HasMetadata = p2.moment.metadata ~= nil
		elseif p2.kind == "moment" then
			local Moment = p2.moment
			HasMetadata = Moment ~= nil and Moment.metadata ~= nil
		else
			HasMetadata = false
		end
		if not HasMetadata then
			return false
		end
		local Moment = p2.moment
		
		if Moment.entityType ~= "edpVideo" then
			return true
		end
		local UniverseId: number = Moment.metadata.universeId
		
		if UniverseId == nil or UniverseId <= 0 then
			return false
		end
		local Text = tostring(UniverseId)
		local Playability = Playabilities[Text]
		
		if Playability == nil then
			Playability = GameGetPlayabilityStoreModule(false).getPlayability(Text)
			Playabilities[Text] = Playability
		end
		return IsVideoEligibleForPlayabilityFunction(Playability.status(p3) == "Ready", Playability.data(p3))
	end
	
	return {
		getActiveIndex = function(p2): number
			-- upvalues: p1 (copy), v11 (copy)
			local Items = p1.getItems(p2)
			local CurrentIndex: number = p1.getCurrentIndex(p2)
			local Count = 0
			
			for i = 1, math.min(CurrentIndex - 1, #Items) do
				if v11(Items[i], p2) then
					Count += 1
				end
			end
			local Item = Items[CurrentIndex]
			
			return if Item == nil or not v11(Item, p2) then Count + 0.5 else Count + 1
		end,
		getItems = function(p3)
			-- upvalues: p1 (copy), v11 (copy), ToMediaItemModule (upval)
			local List = {}
			
			for _, value in p1.getItems(p3) do
				if v11(value, p3) then
					local MediaItemModule = ToMediaItemModule(value, { includeLocalTts = true })
					
					if MediaItemModule ~= nil then
						table.insert(List, MediaItemModule)
					end
				end
			end
			return List
		end,
		getPlaybackActive = GetPlaybackActive,
		getCanAutoPlay = GetCanAutoPlay
	}
end