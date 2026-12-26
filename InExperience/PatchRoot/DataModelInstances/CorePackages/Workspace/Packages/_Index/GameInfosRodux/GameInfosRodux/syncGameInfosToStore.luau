-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.1ms ]]

local Parent = script:FindFirstAncestor("GameInfosRodux").Parent
local CryoModule = require(Parent.Cryo)
local DataHydrationModule = require(Parent.DataHydration)
local _ = require(Parent.DiscoveryTypes)
local TutilsModule = require(Parent.tutils)
local FFlagLuaAppNonSduiEmphasisTileIarcRatingIcon = require(Parent.SharedFlags).FFlagLuaAppNonSduiEmphasisTileIarcRatingIcon
local FFlagLuaAppNonSduiStandardTileIarcRatingIcon = require(Parent.SharedFlags).FFlagLuaAppNonSduiStandardTileIarcRatingIcon
local v1 = if FFlagLuaAppNonSduiEmphasisTileIarcRatingIcon or FFlagLuaAppNonSduiStandardTileIarcRatingIcon then true else nil
local Flags = { creator = true }

local function toStoreItem(StoreItem)
	-- upvalues: v1 (copy)
	return {
		universeId = StoreItem.universeId,
		rootPlaceId = StoreItem.placeId,
		name = StoreItem.name,
		playerCount = StoreItem.playerCount,
		contentMaturity = StoreItem.contentMaturity,
		gameMinimumAge = StoreItem.minimumAge,
		gameAgeDisplayName = StoreItem.ageRecommendationDisplayName,
		creator = if StoreItem.creatorId or StoreItem.creatorName then { id = StoreItem.creatorId, name = StoreItem.creatorName } else nil,
		ratingAuthority = if v1 then StoreItem.ratingAuthority else nil,
		ageRatingDisplayText = if v1 then StoreItem.ageRatingDisplayText else nil,
		ratingMinimizedIconContentId = if v1 then StoreItem.ratingMinimizedIconContentId else nil,
		ratingMinimizedIconAspectRatio = if v1 then StoreItem.ratingMinimizedIconAspectRatio else nil,
		ratingFullIconContentId = if v1 then StoreItem.ratingFullIconContentId else nil,
		ratingFullIconAspectRatio = if v1 then StoreItem.ratingFullIconAspectRatio else nil
	}
end

local function isUnchanged(p1, p2)
	-- upvalues: TutilsModule (copy), CryoModule (copy), Flags (copy)
	if not p1 then
		return false
	elseif not TutilsModule.shallowEqual(p1, CryoModule.Dictionary.join(p1, p2), Flags) then
		return false
	else
		local Creator = p2.creator
		
		if Creator == nil then
			return true
		else
			return TutilsModule.shallowEqual(p1.creator, Creator)
		end
	end
end

local function syncVotesToStore(List)
	-- upvalues: DataHydrationModule (copy)
	local VotesStore = DataHydrationModule.Game.getVotesStore(false)
	local T = {}
	local Flag = false
	
	for i, Value in List do
		local TotalUpVotes = Value.totalUpVotes
		local TotalDownVotes = Value.totalDownVotes
		
		if TotalUpVotes ~= nil and TotalDownVotes ~= nil then
			local Vote = VotesStore.getVote(i)
			local DataResult = Vote and Vote.data(false)
			
			if not DataResult or DataResult.upVotes ~= TotalUpVotes or DataResult.downVotes ~= TotalDownVotes then
				T[i] = { upVotes = TotalUpVotes, downVotes = TotalDownVotes }
				Flag = true
			end
		end
	end
	if Flag then
		VotesStore.updateVoteItems(T)
	end
end

return function(List)
	-- upvalues: DataHydrationModule (copy), toStoreItem (copy), CryoModule (copy), TutilsModule (copy), Flags (copy), syncVotesToStore (copy)
	local GameInfoStore = DataHydrationModule.Game.getGameInfoStore(false)
	local T = {}
	local Flag = false
	
	for i, Value in List do
		local StoreItem = toStoreItem(Value)
		local GameInfo = GameInfoStore.getGameInfo(i)
		local DataResult = if GameInfo then GameInfo.data(false) else nil
		local Creator = if DataResult then DataResult.creator else nil
		
		if Creator and StoreItem.creator then
			StoreItem.creator = CryoModule.Dictionary.join(Creator, StoreItem.creator)
		end
		local Flag1 = nil
		if DataResult then
			if TutilsModule.shallowEqual(DataResult, CryoModule.Dictionary.join(DataResult, StoreItem), Flags) then
				local Creator1 = StoreItem.creator
				Flag1 = Creator1 == nil or TutilsModule.shallowEqual(DataResult.creator, Creator1)
			else
				Flag1 = false
			end
		else
			Flag1 = false
		end
		if not Flag1 then
			T[i] = StoreItem
			Flag = true
		end
	end
	if Flag then
		GameInfoStore.updateGameInfos(T, false)
	end
	syncVotesToStore(List)
end