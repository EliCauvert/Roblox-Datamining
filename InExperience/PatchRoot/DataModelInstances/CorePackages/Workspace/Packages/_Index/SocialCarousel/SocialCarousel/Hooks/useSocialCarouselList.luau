-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 7.1ms ]]

local SocialCarousel = script:FindFirstAncestor("SocialCarousel")
local Parent = SocialCarousel.Parent
local FriendsCommonModule = require(Parent.FriendsCommon)
local GameJoinCardModule = require(Parent.GameJoinCard)
local UseLocalUserIdFunction = require(Parent.RobloxAppHooks).useLocalUserId
local CryoModule = require(Parent.Cryo)
local ReactModule = require(Parent.React)
local RoactUtilsModule = require(Parent.RoactUtils)
local ResponsiveModule = require(Parent.Responsive)
local TutilsModule = require(Parent.tutils)
local UseFriendsListOrderedByPresenceFunction = FriendsCommonModule.Hooks.useFriendsListOrderedByPresence
local UsePrefetchInGameFriendsMediaFunction = GameJoinCardModule.usePrefetchInGameFriendsMedia
local UseGetFriendRequestsModule = require(SocialCarousel.Hooks.useGetFriendRequests)
local UseGetRecommendationsModule = require(SocialCarousel.Hooks.useGetRecommendations)
local GetDeepValueModule = require(SocialCarousel.Utils.getDeepValue)
local EnumsModule = require(SocialCarousel.Common.Enums)
local ConstantsModule = require(SocialCarousel.Common.Constants)
local UseSelectorFunction = RoactUtilsModule.Hooks.RoactRodux.useSelector
local UsePreferredInputFunction = ResponsiveModule.usePreferredInput
local UseIsSpatialFunction = ResponsiveModule.useIsSpatial
local UseGetFriendsCountByUserIdFunction = require(Parent.FriendsHydrationReact).useGetFriendsCountByUserId
local UseSignalStateFunction = require(Parent.SignalsReact).useSignalState
local FriendsRequestsStore = require(Parent.DataHydration.FriendsRequests).FriendsRequestsStore
local FIntSocialCarouselShowRecsLimit = require(SocialCarousel.Flags).FIntSocialCarouselShowRecsLimit
local FFlagSocialCarouselShowLoadingSkeletonModule = require(SocialCarousel.Flags.FFlagSocialCarouselShowLoadingSkeleton)
local SharedFlagsModule = require(Parent.SharedFlags)
local FFlagShowRequestsInCarouselForAllUsers = SharedFlagsModule.FFlagShowRequestsInCarouselForAllUsers
local FFlagSocialCarouselShareQREnabled = SharedFlagsModule.FFlagSocialCarouselShareQREnabled
local FIntFriendsCarouselInitialFetchSize = SharedFlagsModule.FIntFriendsCarouselInitialFetchSize
local PrefetchFriendGameMedia = game:DefineFastFlag("PrefetchFriendGameMedia", false)
local FFlagSocialCarouselStableSelectorsModule = require(SocialCarousel.Flags.FFlagSocialCarouselStableSelectors)
local FFlagSocialCarouselFriendRequestCountSignalsModule = require(SocialCarousel.Flags.FFlagSocialCarouselFriendRequestCountSignals)
local Tile = EnumsModule.Tile
local TileGroup = EnumsModule.TileGroup
local List = {
	{ tileGroup = TileGroup.AddFriends },
	{ tileGroup = TileGroup.FriendsListWithRecommendations }
}

if FFlagShowRequestsInCarouselForAllUsers then
	table.insert(List, { tileGroup = TileGroup.FriendRequests })
end
local Flags = { skipFetch = true }

return function(p1, p2)
	-- upvalues: List (copy), UseLocalUserIdFunction (copy), UseGetRecommendationsModule (copy), UseFriendsListOrderedByPresenceFunction (copy), FIntFriendsCarouselInitialFetchSize (copy), PrefetchFriendGameMedia (copy), UsePrefetchInGameFriendsMediaFunction (copy), UsePreferredInputFunction (copy), ResponsiveModule (copy), FFlagSocialCarouselShareQREnabled (copy), UseIsSpatialFunction (copy), FFlagSocialCarouselFriendRequestCountSignalsModule (copy), ReactModule (copy), FriendsRequestsStore (copy), UseSignalStateFunction (copy), UseSelectorFunction (copy), GetDeepValueModule (copy), ConstantsModule (copy), FFlagSocialCarouselStableSelectorsModule (copy), TutilsModule (copy), UseGetFriendsCountByUserIdFunction (copy), Flags (copy), FFlagShowRequestsInCarouselForAllUsers (copy), TileGroup (copy), UseGetFriendRequestsModule (copy), FIntSocialCarouselShowRecsLimit (copy), Tile (copy), CryoModule (copy), FFlagSocialCarouselShowLoadingSkeletonModule (copy)
	local p3 = p2 or List
	local UseLocalUserIdResult = UseLocalUserIdFunction()
	local UseGetRecommendationsModuleResult = UseGetRecommendationsModule(UseLocalUserIdResult)
	local UseFriendsListOrderedByPresenceResult = UseFriendsListOrderedByPresenceFunction({
		userId = UseLocalUserIdResult,
		pageSize = FIntFriendsCarouselInitialFetchSize
	})
	
	if PrefetchFriendGameMedia then
		UsePrefetchInGameFriendsMediaFunction(UseFriendsListOrderedByPresenceResult.onlineFriends)
	end
	local IsUsePreferredInputResultMatch = UsePreferredInputFunction() == ResponsiveModule.Input.Directional
	local UseIsSpatialResult = if FFlagSocialCarouselShareQREnabled then UseIsSpatialFunction() else false
	local UseSignalStateResult = if FFlagSocialCarouselFriendRequestCountSignalsModule then UseSignalStateFunction(ReactModule.useMemo(function()
		-- upvalues: FriendsRequestsStore (upval)
		return FriendsRequestsStore.get().getFriendsRequestCount()
	end, {}).data) or 0 else UseSelectorFunction(function(p4)
		-- upvalues: GetDeepValueModule (upval), p1 (copy), ConstantsModule (upval)
		return {
			friendRequestCount = GetDeepValueModule(p4, string.format("%s.Friends.requests.receivedCount", p1 or ConstantsModule.RODUX_KEY)) or 0
		}
	end, if FFlagSocialCarouselStableSelectorsModule then TutilsModule.shallowEqual else nil).friendRequestCount
	local UseGetFriendsCountByUserIdResult = UseGetFriendsCountByUserIdFunction(tostring(UseLocalUserIdResult or ""), Flags) or 0
	local UseMemoResult = if FFlagShowRequestsInCarouselForAllUsers then ReactModule.useMemo(function(): boolean
		-- upvalues: p3 (copy), TileGroup (upval)
		for _, Value in p3 do
			if Value.tileGroup == TileGroup.FriendRequests then
				return true
			end
		end
		return false
	end, { p3 }) else false
	local UseGetFriendRequestsModuleResult = if FFlagShowRequestsInCarouselForAllUsers then UseGetFriendRequestsModule(UseMemoResult and UseGetFriendsCountByUserIdResult < FIntFriendsCarouselInitialFetchSize) else nil
	local IsUseGetFriendsCountByUserIdResultBelow: boolean = IsUsePreferredInputResultMatch and UseGetFriendsCountByUserIdResult <= FIntSocialCarouselShowRecsLimit
	local UseMemoResult1 = UseGetFriendRequestsModuleResult
	local UseGetFriendsCountByUserIdResult1 = if FFlagShowRequestsInCarouselForAllUsers then UseGetFriendsCountByUserIdResult else nil
	
	if FFlagShowRequestsInCarouselForAllUsers then
		local Largest = math.max(UseGetFriendsCountByUserIdResult, #UseFriendsListOrderedByPresenceResult.onlineFriends + #UseFriendsListOrderedByPresenceResult.offlineFriends)
		UseGetFriendsCountByUserIdResult1 = Largest
		local Largest1 = math.max(FIntFriendsCarouselInitialFetchSize - Largest - (if IsUseGetFriendsCountByUserIdResultBelow then #UseGetRecommendationsModuleResult else 0), 0)
		UseMemoResult1 = ReactModule.useMemo(function()
			-- upvalues: UseGetFriendRequestsModuleResult (copy), UseFriendsListOrderedByPresenceResult (copy), IsUseGetFriendsCountByUserIdResultBelow (copy), UseGetRecommendationsModuleResult (copy), Largest1 (copy)
			if #UseGetFriendRequestsModuleResult == 0 then
				return UseGetFriendRequestsModuleResult
			end
			local T = {}
			
			for _, OnlineFriend in UseFriendsListOrderedByPresenceResult.onlineFriends do
				T[tostring(OnlineFriend.id)] = true
			end
			for _, OfflineFriend in UseFriendsListOrderedByPresenceResult.offlineFriends do
				T[tostring(OfflineFriend.id)] = true
			end
			if IsUseGetFriendsCountByUserIdResultBelow then
				for _, Value in UseGetRecommendationsModuleResult do
					T[tostring(Value.id)] = true
				end
			end
			local List = {}
			
			for _, Value1 in UseGetFriendRequestsModuleResult do
				if Largest1 <= #List then break end
				if not T[tostring(Value1.id)] then
					table.insert(List, Value1)
				end
			end
			return List
		end, {
			UseFriendsListOrderedByPresenceResult.onlineFriends,
			UseFriendsListOrderedByPresenceResult.offlineFriends,
			UseGetRecommendationsModuleResult, UseGetFriendRequestsModuleResult,
			IsUseGetFriendsCountByUserIdResultBelow, Largest1
		})
	end
	local NoIsUsePreferredInputResultMatch: boolean = UseGetFriendsCountByUserIdResult == 0 and not IsUsePreferredInputResultMatch
	local NoUseIsSpatialResult: boolean = FFlagSocialCarouselShareQREnabled and (UseGetFriendsCountByUserIdResult == 0 and (not IsUsePreferredInputResultMatch and not UseIsSpatialResult))
	
	if FFlagShowRequestsInCarouselForAllUsers then
		local IsUseGetFriendsCountByUserIdResultMatch = UseGetFriendsCountByUserIdResult1 == 0
		local Enabled = #UseMemoResult1 > 0
		NoIsUsePreferredInputResultMatch = NoIsUsePreferredInputResultMatch and (IsUseGetFriendsCountByUserIdResultMatch and not Enabled)
		NoUseIsSpatialResult = NoUseIsSpatialResult and (IsUseGetFriendsCountByUserIdResultMatch and not Enabled)
	end
	local UseMemoResult11 = ReactModule.useMemo(function()
		-- upvalues: TileGroup (upval), UseFriendsListOrderedByPresenceResult (copy), Tile (upval), IsUseGetFriendsCountByUserIdResultBelow (copy), UseGetRecommendationsModuleResult (copy), NoUseIsSpatialResult (ref), NoIsUsePreferredInputResultMatch (ref), FFlagShowRequestsInCarouselForAllUsers (upval), UseMemoResult1 (ref)
		local Map = {
			[TileGroup.FriendsList] = {
				{
					tiles = UseFriendsListOrderedByPresenceResult.onlineFriends,
					tileType = Tile.Friend
				},
				{
					tiles = UseFriendsListOrderedByPresenceResult.offlineFriends,
					tileType = Tile.Friend
				}
			},
			[TileGroup.FriendsListWithRecommendations] = {
				{
					tiles = UseFriendsListOrderedByPresenceResult.onlineFriends,
					tileType = Tile.Friend
				},
				if IsUseGetFriendsCountByUserIdResultBelow then {
					tiles = UseGetRecommendationsModuleResult,
					tileType = Tile.Recommendation
				} else nil,
				{
					tiles = UseFriendsListOrderedByPresenceResult.offlineFriends,
					tileType = Tile.Friend
				}
			},
			[TileGroup.AddFriends] = {
				{ tileType = Tile.AddFriends },
				if NoUseIsSpatialResult then { tileType = Tile.ShareQR } else nil,
				if NoIsUsePreferredInputResultMatch then { tileType = Tile.FriendsHint } else nil
			},
			[TileGroup.StartSquad] = { { tileType = Tile.StartSquad } }
		}
		
		if FFlagShowRequestsInCarouselForAllUsers then
			Map[TileGroup.FriendRequests] = {
				{ tiles = UseMemoResult1, tileType = Tile.FriendRequest }
			}
		end
		return Map
	end, {
		UseFriendsListOrderedByPresenceResult.onlineFriends,
		UseFriendsListOrderedByPresenceResult.offlineFriends,
		UseGetRecommendationsModuleResult,
		if FFlagShowRequestsInCarouselForAllUsers then UseMemoResult1 else nil,
		IsUseGetFriendsCountByUserIdResultBelow, NoIsUsePreferredInputResultMatch,
		if FFlagSocialCarouselShareQREnabled then NoUseIsSpatialResult else nil
	})
	
	return {
		tiles = ReactModule.useMemo(function()
			-- upvalues: p3 (copy), UseMemoResult11 (copy), CryoModule (upval)
			local List = {}
			
			for _, Value in p3 do
				for _, Value1 in UseMemoResult11[Value.tileGroup] do
					if Value1 then
						if not Value1.tiles then
							table.insert(List, {
								tileType = Value1.tileType,
								onActivated = Value.onActivated
							})
							continue
						end
						for _, Tile in Value1.tiles do
							table.insert(List, CryoModule.Dictionary.join(Tile, {
								tileType = Value1.tileType,
								onActivated = Value.onActivated
							}))
						end
					end
				end
			end
			return List
		end, { UseMemoResult11, p3 }),
		friendCount = UseGetFriendsCountByUserIdResult,
		friendRequestCount = UseSignalStateResult,
		friendRequests = if FFlagShowRequestsInCarouselForAllUsers then UseMemoResult1 else nil,
		recommendationCount = #UseGetRecommendationsModuleResult,
		refreshFriendsList = UseFriendsListOrderedByPresenceResult.refreshFriendsData,
		isLoading = FFlagSocialCarouselShowLoadingSkeletonModule and UseFriendsListOrderedByPresenceResult.isLoading
	}
end